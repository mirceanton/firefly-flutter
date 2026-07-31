package com.mirceanton.firefly_flutter

import android.content.Intent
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

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // There's no runtime permission dialog for notification access —
        // Android only exposes it through this settings screen (see
        // NotificationCaptureService).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, notificationCaptureChannel)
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
                    else -> result.notImplemented()
                }
            }
    }
}
