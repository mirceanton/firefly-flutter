package com.mirceanton.firefly_flutter

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.util.Log
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

// Headless Flutter engine running the Dart side of notification capture
// (`captureBackgroundMain` in lib/main.dart — parsing, correlation, account
// mapping, Firefly submission) for work that has to happen without the UI:
// right after NotificationCaptureService logs a capture, and when "Save" is
// tapped on a capture notification. Keeping that logic in Dart means
// notification_parsers.dart stays the single source of truth instead of
// being ported to Kotlin.
//
// Started lazily, and torn down after IDLE_TIMEOUT_MS without calls so an
// extra Dart isolate isn't held in memory while nothing is happening.
// Everything here runs on the main thread.
object CaptureEngine {
    private const val TAG = "CaptureEngine"
    private const val CHANNEL = "com.mirceanton.firefly_flutter/capture_background"
    private const val ENTRYPOINT = "captureBackgroundMain"
    private const val IDLE_TIMEOUT_MS = 60_000L
    private const val STARTUP_TIMEOUT_MS = 20_000L

    private class PendingCall(
        val method: String,
        val arguments: Any?,
        val onResult: (Any?) -> Unit,
    )

    private val mainHandler = Handler(Looper.getMainLooper())
    private var engine: FlutterEngine? = null
    private var channel: MethodChannel? = null
    private var ready = false
    private var inFlight = 0
    private val queued = ArrayDeque<PendingCall>()

    private val shutdown = Runnable { destroyIfIdle() }
    private val startupTimeout = Runnable {
        if (ready) return@Runnable
        Log.e(TAG, "Dart entrypoint never signalled ready")
        failQueued()
        destroy()
    }

    /** Calls [method] on the Dart side. [onResult] fires exactly once, with
     * null if anything went wrong. */
    fun invoke(context: Context, method: String, arguments: Any?, onResult: (Any?) -> Unit) {
        mainHandler.removeCallbacks(shutdown)
        val call = PendingCall(method, arguments, onResult)
        if (engine == null) {
            try {
                start(context.applicationContext)
            } catch (e: Exception) {
                Log.e(TAG, "Failed to start capture engine", e)
                destroy()
                onResult(null)
                return
            }
        }
        if (ready) send(call) else queued.addLast(call)
    }

    private fun start(context: Context) {
        val loader = FlutterInjector.instance().flutterLoader()
        loader.startInitialization(context)
        loader.ensureInitializationComplete(context, null)

        val engine = FlutterEngine(context)
        val channel = MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL)
        channel.setMethodCallHandler { call, result ->
            if (call.method == "ready") {
                ready = true
                mainHandler.removeCallbacks(startupTimeout)
                result.success(null)
                while (queued.isNotEmpty()) send(queued.removeFirst())
            } else {
                result.notImplemented()
            }
        }
        this.engine = engine
        this.channel = channel
        ready = false
        mainHandler.postDelayed(startupTimeout, STARTUP_TIMEOUT_MS)
        engine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint(loader.findAppBundlePath(), ENTRYPOINT),
        )
    }

    private fun send(call: PendingCall) {
        val channel = channel ?: return call.onResult(null)
        inFlight++
        channel.invokeMethod(call.method, call.arguments, object : MethodChannel.Result {
            override fun success(result: Any?) = finish(call, result)

            override fun error(code: String, message: String?, details: Any?) {
                Log.e(TAG, "${call.method} failed: $code $message")
                finish(call, null)
            }

            override fun notImplemented() {
                Log.e(TAG, "${call.method} not implemented on the Dart side")
                finish(call, null)
            }
        })
    }

    private fun finish(call: PendingCall, result: Any?) {
        inFlight--
        call.onResult(result)
        scheduleShutdown()
    }

    private fun scheduleShutdown() {
        mainHandler.removeCallbacks(shutdown)
        mainHandler.postDelayed(shutdown, IDLE_TIMEOUT_MS)
    }

    private fun failQueued() {
        while (queued.isNotEmpty()) queued.removeFirst().onResult(null)
    }

    private fun destroyIfIdle() {
        if (inFlight > 0 || queued.isNotEmpty()) return scheduleShutdown()
        destroy()
    }

    private fun destroy() {
        mainHandler.removeCallbacks(startupTimeout)
        mainHandler.removeCallbacks(shutdown)
        engine?.destroy()
        engine = null
        channel = null
        ready = false
        inFlight = 0
    }
}
