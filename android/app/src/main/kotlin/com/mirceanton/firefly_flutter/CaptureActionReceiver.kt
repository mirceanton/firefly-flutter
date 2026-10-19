package com.mirceanton.firefly_flutter

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

// Handles a capture notification's "Save" button: submits the candidate to
// Firefly as-is through the headless CaptureEngine, without opening the app.
// A connectivity failure still counts as saved — the Dart side queues it in
// the offline queue exactly like the transaction form does.
class CaptureActionReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != CaptureNotifications.ACTION_SAVE) return
        val id = intent.getStringExtra(CaptureNotifications.EXTRA_CANDIDATE_ID) ?: return
        val title = intent.getStringExtra(CaptureNotifications.EXTRA_TITLE) ?: "Captured transaction"
        val appContext = context.applicationContext

        val pending = goAsync()
        CaptureNotifications.showSaving(appContext, id, title)
        CaptureEngine.invoke(appContext, "quickSave", id) { result ->
            try {
                @Suppress("UNCHECKED_CAST")
                val map = result as? Map<String, Any?>
                when (map?.get("status")) {
                    "saved", "queued", "gone" -> CaptureNotifications.cancel(appContext, id)
                    else -> CaptureNotifications.showFailure(
                        appContext,
                        id,
                        title,
                        map?.get("message") as? String ?: "something went wrong",
                    )
                }
                CaptureBridge.notifyForeground("capturesChanged", mapOf("saved" to true))
            } finally {
                pending.finish()
            }
        }
    }
}
