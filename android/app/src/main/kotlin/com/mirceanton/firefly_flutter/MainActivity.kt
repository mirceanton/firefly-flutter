package com.mirceanton.firefly_flutter

import android.Manifest
import android.app.NotificationManager
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// local_auth's Android biometric prompt (androidx.biometric.BiometricPrompt)
// requires a FragmentActivity host — plain FlutterActivity doesn't satisfy
// that, so authenticate() would throw at runtime without this.
class MainActivity : FlutterFragmentActivity() {
    private val notificationCaptureChannel =
        "com.mirceanton.firefly_flutter/notification_capture"

    override fun onCreate(savedInstanceState: Bundle?) {
        // Before super.onCreate, which starts the Dart side — so the open
        // request is already there when Dart first asks for it. Skipped on
        // recreation, where the original launch intent gets redelivered.
        if (savedInstanceState == null) handleCaptureIntent(intent)
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleCaptureIntent(intent)
    }

    override fun onResume() {
        super.onResume()
        NotificationCaptureService.requestRebindIfGranted(this)
    }

    private fun handleCaptureIntent(intent: Intent?) {
        if (intent == null) return
        // Relaunching from Recents replays whatever intent started the task.
        if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) return
        val id = intent.getStringExtra(CaptureNotifications.EXTRA_CANDIDATE_ID) ?: return
        intent.removeExtra(CaptureNotifications.EXTRA_CANDIDATE_ID)
        // Notification actions don't dismiss their notification on their own.
        CaptureNotifications.cancel(this, id)
        CaptureBridge.pendingOpen = mapOf(
            "id" to id,
            "edit" to (intent.action == CaptureNotifications.ACTION_EDIT),
        )
        CaptureBridge.notifyForeground("captureOpenRequested")
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // There's no runtime permission dialog for notification access —
        // Android only exposes it through this settings screen (see
        // NotificationCaptureService).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, notificationCaptureChannel)
            .also { CaptureBridge.foregroundChannel = it }
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "openNotificationAccessSettings" -> {
                        startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
                        result.success(null)
                    }
                    // Launchable apps only (see the manifest's <queries> block) —
                    // this is a picker for "which app's notifications to keep",
                    // not a general package listing.
                    "listInstalledApps" -> {
                        val pm = packageManager
                        val apps = pm.getInstalledApplications(0)
                            .filter { pm.getLaunchIntentForPackage(it.packageName) != null }
                            .map {
                                mapOf(
                                    "packageName" to it.packageName,
                                    "label" to pm.getApplicationLabel(it).toString(),
                                )
                            }
                            .sortedBy { it["label"] }
                        result.success(apps)
                    }
                    "getTrackedPackages" -> {
                        val prefs = getSharedPreferences(
                            NotificationCaptureService.PREFS_NAME,
                            MODE_PRIVATE,
                        )
                        val tracked = prefs.getStringSet(
                            NotificationCaptureService.PREF_TRACKED_PACKAGES,
                            emptySet(),
                        )
                        result.success(tracked!!.toList())
                    }
                    "setTrackedPackages" -> {
                        @Suppress("UNCHECKED_CAST")
                        val packages = (call.arguments as List<String>).toSet()
                        getSharedPreferences(NotificationCaptureService.PREFS_NAME, MODE_PRIVATE)
                            .edit()
                            .putStringSet(NotificationCaptureService.PREF_TRACKED_PACKAGES, packages)
                            .apply()
                        result.success(null)
                    }
                    "getCaptureStatus" -> {
                        val manager = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
                        result.success(
                            mapOf(
                                "listenerAccessGranted" to
                                    NotificationCaptureService.isAccessGranted(this),
                                "alertsEnabled" to manager.areNotificationsEnabled(),
                            ),
                        )
                    }
                    // Android 13+ only shows its dialog a couple of times;
                    // after that the user has to flip it in app settings,
                    // which openAppNotificationSettings covers.
                    "requestAlertPermission" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
                            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) !=
                            PackageManager.PERMISSION_GRANTED
                        ) {
                            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 0)
                        }
                        result.success(null)
                    }
                    "openAppNotificationSettings" -> {
                        startActivity(
                            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                                .putExtra(Settings.EXTRA_APP_PACKAGE, packageName),
                        )
                        result.success(null)
                    }
                    "cancelCaptureNotification" -> {
                        CaptureNotifications.cancel(this, call.arguments as String)
                        result.success(null)
                    }
                    "takePendingCaptureOpen" -> {
                        result.success(CaptureBridge.pendingOpen)
                        CaptureBridge.pendingOpen = null
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        CaptureBridge.foregroundChannel = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
