package com.mirceanton.firefly_flutter

import android.app.Notification
import android.content.ComponentName
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone

// Logs notifications from a user-chosen set of apps (picked in-app via
// NotificationCaptureAppPickerScreen, stored in PREFS_NAME/
// PREF_TRACKED_PACKAGES — see MainActivity's setTrackedPackages/
// getTrackedPackages channel handlers) to a local JSONL file. The Dart side
// (notification_parsers.dart) parses that file into candidate transactions;
// after each capture CaptureEngine runs that Dart code headlessly so a
// "captured transaction" notification can be posted (see
// CaptureNotifications).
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
        private const val PREF_LAST_POST_TIME = "last_captured_post_time"

        // A bank notification and its Google Wallet counterpart for the same
        // purchase land a few seconds apart (see notification_correlator.dart).
        // Waiting briefly before processing lets most pairs merge before the
        // first alert goes out, instead of alerting on the half that has no
        // merchant name and silently updating it a moment later.
        private const val PROCESS_DEBOUNCE_MS = 4_000L

        private const val RECENT_KEYS_LIMIT = 64

        fun componentName(context: Context) =
            ComponentName(context, NotificationCaptureService::class.java)

        fun isAccessGranted(context: Context): Boolean {
            val enabled = Settings.Secure.getString(
                context.contentResolver,
                "enabled_notification_listeners",
            ) ?: return false
            val component = componentName(context)
            return enabled.split(':').any {
                ComponentName.unflattenFromString(it) == component
            }
        }

        /** Asks Android to (re)bind the listener if access is granted but it
         * isn't currently connected. Android routinely leaves a listener
         * unbound after the app is updated/reinstalled, or after the process
         * gets killed, and doesn't always bring it back on its own — the
         * main reason captures used to silently stop. A no-op when already
         * bound. */
        fun requestRebindIfGranted(context: Context) {
            if (!isAccessGranted(context)) return
            try {
                NotificationListenerService.requestRebind(componentName(context))
            } catch (e: Exception) {
                Log.w(TAG, "requestRebind failed", e)
            }
        }
    }

    private val isoFormat =
        SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
            timeZone = TimeZone.getTimeZone("UTC")
        }

    private val mainHandler = Handler(Looper.getMainLooper())
    private val processRunnable = Runnable { CaptureProcessor.process(applicationContext) }

    // Android reposts the same notification (same key + postTime) on some
    // updates; skip those here rather than appending identical lines.
    private val recentKeys = LinkedHashSet<String>()

    override fun onListenerConnected() {
        super.onListenerConnected()
        // Anything posted while the listener was unbound never reached
        // onNotificationPosted — sweep what's still in the shade. Only
        // notifications newer than the last capture are taken, so a
        // reconnect doesn't re-append everything already logged.
        val lastPostTime = prefs().getLong(PREF_LAST_POST_TIME, 0L)
        val missed = try {
            activeNotifications
                ?.filter { it.postTime > lastPostTime }
                ?.sortedBy { it.postTime }
                .orEmpty()
        } catch (e: Exception) {
            Log.w(TAG, "Couldn't read active notifications", e)
            emptyList()
        }
        var capturedAny = false
        for (sbn in missed) {
            if (capture(sbn)) capturedAny = true
        }
        if (capturedAny) scheduleProcessing()
    }

    override fun onListenerDisconnected() {
        super.onListenerDisconnected()
        try {
            NotificationListenerService.requestRebind(componentName(this))
        } catch (e: Exception) {
            Log.w(TAG, "requestRebind failed", e)
        }
    }

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        if (capture(sbn)) scheduleProcessing()
    }

    private fun scheduleProcessing() {
        mainHandler.removeCallbacks(processRunnable)
        mainHandler.postDelayed(processRunnable, PROCESS_DEBOUNCE_MS)
    }

    private fun prefs() = getSharedPreferences(PREFS_NAME, MODE_PRIVATE)

    /** Returns true if the notification was written to the capture log. */
    private fun capture(sbn: StatusBarNotification): Boolean {
        if (sbn.packageName == packageName) return false
        val prefs = prefs()
        val tracked = prefs.getStringSet(PREF_TRACKED_PACKAGES, emptySet()) ?: emptySet()
        if (sbn.packageName !in tracked) return false

        val notification = sbn.notification
        // Group summaries ("3 new notifications") repeat or replace the
        // content of their children rather than describing a purchase.
        if (notification.flags and Notification.FLAG_GROUP_SUMMARY != 0) return false

        val dedupeKey = "${sbn.key}|${sbn.postTime}"
        if (!recentKeys.add(dedupeKey)) return false
        if (recentKeys.size > RECENT_KEYS_LIMIT) recentKeys.remove(recentKeys.first())

        val extras = notification.extras
        val textLines = extras.getCharSequenceArray(Notification.EXTRA_TEXT_LINES)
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
            // InboxStyle notifications (several bundled messages) keep their
            // real content here, with EXTRA_TEXT reduced to a summary.
            if (textLines != null && textLines.isNotEmpty()) {
                put("textLines", JSONArray(textLines.map { it?.toString() }))
            }
            put("category", notification.category)
        }

        return try {
            File(filesDir, LOG_FILE).appendText(payload.toString() + "\n")
            if (sbn.postTime > prefs.getLong(PREF_LAST_POST_TIME, 0L)) {
                prefs.edit().putLong(PREF_LAST_POST_TIME, sbn.postTime).apply()
            }
            Log.d(TAG, "Captured notification from ${sbn.packageName}")
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to write captured notification", e)
            false
        }
    }
}
