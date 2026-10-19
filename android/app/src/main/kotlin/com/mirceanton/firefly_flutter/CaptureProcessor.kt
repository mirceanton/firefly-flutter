package com.mirceanton.firefly_flutter

import android.content.Context
import io.flutter.plugin.common.MethodChannel

// Glue between the capture pipeline's native pieces (listener service,
// notification action receiver) and its Dart pieces (the headless
// CaptureEngine, plus the UI engine when the app happens to be open).
object CaptureProcessor {
    /** Re-runs the Dart parse/correlate pass over the capture log and posts a
     * notification for each newly captured transaction. */
    fun process(context: Context) {
        CaptureEngine.invoke(context, "process", null) { result ->
            CaptureBridge.notifyForeground("capturesChanged", mapOf("saved" to false))
            @Suppress("UNCHECKED_CAST")
            val alerts = result as? List<Map<String, Any?>> ?: return@invoke
            CaptureNotifications.show(context, alerts)
        }
    }
}

// The UI engine's end of the notification_capture channel, set by
// MainActivity while its engine is attached, so background work can tell
// the open app to refresh its pending-capture list.
object CaptureBridge {
    var foregroundChannel: MethodChannel? = null

    /** Set when a capture notification (or its Edit action) launched/resumed
     * MainActivity; consumed by Dart via `takePendingCaptureOpen`. */
    var pendingOpen: Map<String, Any>? = null

    fun notifyForeground(method: String, arguments: Any? = null) {
        foregroundChannel?.invokeMethod(method, arguments)
    }
}
