package com.mirceanton.firefly_flutter

import android.app.Notification
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log
import org.json.JSONObject
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone

// Dev-only capture tool: logs notifications from a user-chosen set of apps
// (picked in-app via NotificationCaptureAppPickerScreen, stored in
// PREFS_NAME/PREF_TRACKED_PACKAGES — see MainActivity's
// setTrackedPackages/getTrackedPackages channel handlers) to a local JSONL
// file, as real samples for building the future notification-to-transaction
// parser.
//
// The set of apps we can *filter to* is app-chosen, but the OS-level
// permission below isn't scoped per-app — Android only offers "this app may
// read every notification on the device, or none". Every onNotificationPosted
// call fires regardless of source; PREF_TRACKED_PACKAGES is what keeps
// everything not explicitly selected from ever being written to disk.
//
// Requires "notification access", a permission Android only grants through
// Settings > Apps > Special app access, or via adb (no runtime dialog
// exists for it):
//   adb shell cmd notification allow_listener \
//     com.mirceanton.firefly_flutter/com.mirceanton.firefly_flutter.NotificationCaptureService
//
// Pull captured samples with:
//   adb shell run-as com.mirceanton.firefly_flutter \
//     cat files/notification_capture.jsonl
class NotificationCaptureService : NotificationListenerService() {

    companion object {
        private const val TAG = "NotifCapture"
        private const val LOG_FILE = "notification_capture.jsonl"
        const val PREFS_NAME = "notification_capture_prefs"
        const val PREF_TRACKED_PACKAGES = "tracked_packages"
    }

    private val isoFormat =
        SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
            timeZone = TimeZone.getTimeZone("UTC")
        }

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        val tracked = getSharedPreferences(PREFS_NAME, MODE_PRIVATE)
            .getStringSet(PREF_TRACKED_PACKAGES, emptySet()) ?: emptySet()
        if (sbn.packageName !in tracked) return

        val extras = sbn.notification.extras
        val payload = JSONObject().apply {
            put("timestamp", isoFormat.format(Date(sbn.postTime)))
            put("package", sbn.packageName)
            put("title", extras.getCharSequence(Notification.EXTRA_TITLE)?.toString())
            put("text", extras.getCharSequence(Notification.EXTRA_TEXT)?.toString())
            put("bigText", extras.getCharSequence(Notification.EXTRA_BIG_TEXT)?.toString())
            put("subText", extras.getCharSequence(Notification.EXTRA_SUB_TEXT)?.toString())
            put(
                "summaryText",
                extras.getCharSequence(Notification.EXTRA_SUMMARY_TEXT)?.toString(),
            )
            put("infoText", extras.getCharSequence(Notification.EXTRA_INFO_TEXT)?.toString())
            put("category", sbn.notification.category)
        }

        try {
            File(filesDir, LOG_FILE).appendText(payload.toString() + "\n")
            Log.d(TAG, "Captured notification from ${sbn.packageName}")
        } catch (e: Exception) {
            Log.e(TAG, "Failed to write captured notification", e)
        }
    }
}
