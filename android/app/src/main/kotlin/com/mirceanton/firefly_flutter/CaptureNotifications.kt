package com.mirceanton.firefly_flutter

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.graphics.drawable.Icon
import android.os.Build

// The app's own "captured a transaction" notifications. One per candidate,
// tagged with the candidate id so a later capture that merges into the same
// candidate (e.g. Google Wallet's notification filling in the merchant name
// a bank notification lacked) updates it in place instead of stacking a
// second one.
//
// Tapping opens the in-app review pager on that candidate; "Edit" goes
// straight to the prefilled transaction form; "Save" submits it as-is
// without opening the app (see CaptureActionReceiver).
object CaptureNotifications {
    private const val CHANNEL_ID = "captured_transactions"
    private const val NOTIFICATION_ID = 1

    const val ACTION_OPEN = "com.mirceanton.firefly_flutter.action.OPEN_CAPTURE"
    const val ACTION_EDIT = "com.mirceanton.firefly_flutter.action.EDIT_CAPTURE"
    const val ACTION_SAVE = "com.mirceanton.firefly_flutter.action.SAVE_CAPTURE"
    const val EXTRA_CANDIDATE_ID = "capture_candidate_id"
    const val EXTRA_TITLE = "capture_title"

    private const val ACCENT_COLOR = 0xFF0088B0.toInt()

    private fun manager(context: Context) =
        context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

    private fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = manager(context)
        if (manager.getNotificationChannel(CHANNEL_ID) != null) return
        manager.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                "Captured transactions",
                NotificationManager.IMPORTANCE_HIGH,
            ).apply {
                description = "A payment was picked up from a bank or wallet notification."
            },
        )
    }

    private fun builder(context: Context): Notification.Builder {
        ensureChannel(context)
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(context, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context).setPriority(Notification.PRIORITY_HIGH)
        }
        return builder
            .setSmallIcon(R.drawable.ic_stat_capture)
            .setColor(ACCENT_COLOR)
            .setOnlyAlertOnce(true)
    }

    /** [alerts] come from the Dart `process` handler — see
     * capture_background.dart for the map shape. New candidates get posted;
     * already-alerted ones are only updated if the user hasn't dismissed
     * their notification yet. */
    fun show(context: Context, alerts: List<Map<String, Any?>>) {
        val manager = manager(context)
        val active = manager.activeNotifications.mapNotNull { it.tag }.toSet()
        for (alert in alerts) {
            val id = alert["id"] as? String ?: continue
            val isNew = alert["isNew"] as? Boolean ?: false
            if (!isNew && id !in active) continue
            val title = alert["title"] as? String ?: continue
            val text = alert["text"] as? String
            val canSave = alert["canSave"] as? Boolean ?: false
            val whenMillis = (alert["whenMillis"] as? Number)?.toLong()

            val builder = builder(context)
                .setContentTitle(title)
                .setContentText(text)
                .setStyle(Notification.BigTextStyle().bigText(text))
                .setAutoCancel(true)
                .setContentIntent(activityIntent(context, ACTION_OPEN, id))
            if (whenMillis != null) builder.setWhen(whenMillis).setShowWhen(true)
            if (canSave) {
                builder.addAction(
                    action(context, "Save", saveIntent(context, id, title)),
                )
            }
            builder.addAction(action(context, "Edit", activityIntent(context, ACTION_EDIT, id)))
            manager.notify(id, NOTIFICATION_ID, builder.build())
        }
    }

    fun showSaving(context: Context, id: String, title: String) {
        val builder = builder(context)
            .setContentTitle(title)
            .setContentText("Saving to Firefly…")
            .setProgress(0, 0, true)
            .setOngoing(true)
        manager(context).notify(id, NOTIFICATION_ID, builder.build())
    }

    fun showFailure(context: Context, id: String, title: String, message: String) {
        val text = "Couldn't save: $message"
        val builder = builder(context)
            .setContentTitle(title)
            .setContentText(text)
            .setStyle(Notification.BigTextStyle().bigText(text))
            .setAutoCancel(true)
            .setContentIntent(activityIntent(context, ACTION_EDIT, id))
            .addAction(action(context, "Retry", saveIntent(context, id, title)))
            .addAction(action(context, "Edit", activityIntent(context, ACTION_EDIT, id)))
        manager(context).notify(id, NOTIFICATION_ID, builder.build())
    }

    fun cancel(context: Context, id: String) {
        manager(context).cancel(id, NOTIFICATION_ID)
    }

    private fun action(context: Context, label: String, intent: PendingIntent) =
        Notification.Action.Builder(
            Icon.createWithResource(context, R.drawable.ic_stat_capture),
            label,
            intent,
        ).build()

    // requestCode has to differ per (candidate, action) — PendingIntents that
    // only differ in extras are otherwise treated as the same one, and every
    // notification's buttons would act on whichever candidate was posted last.
    private fun requestCode(id: String, action: String) = (id + action).hashCode()

    private fun activityIntent(context: Context, action: String, id: String): PendingIntent {
        val intent = Intent(context, MainActivity::class.java).apply {
            this.action = action
            putExtra(EXTRA_CANDIDATE_ID, id)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
        }
        return PendingIntent.getActivity(
            context,
            requestCode(id, action),
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private fun saveIntent(context: Context, id: String, title: String): PendingIntent {
        val intent = Intent(context, CaptureActionReceiver::class.java).apply {
            action = ACTION_SAVE
            putExtra(EXTRA_CANDIDATE_ID, id)
            putExtra(EXTRA_TITLE, title)
        }
        return PendingIntent.getBroadcast(
            context,
            requestCode(id, ACTION_SAVE),
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }
}
