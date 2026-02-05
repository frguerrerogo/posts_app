package com.example.flutter_challenge.pigeon

import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import com.example.flutter_challenge.R

class NotificationApiImpl(private val context: Context) : NotificationApi {

    companion object {
        private const val CHANNEL_ID = "post_likes_channel"
        private const val CHANNEL_NAME = "Post Likes"
        private const val CHANNEL_DESCRIPTION = "Notificaciones cuando das like a un post"
    }

    init {
        createNotificationChannel()
    }

    /**
     * Creates the notification channel (required for Android 8.0+)
     */
    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val importance = NotificationManager.IMPORTANCE_DEFAULT
            val channel = NotificationChannel(CHANNEL_ID, CHANNEL_NAME, importance).apply {
                description = CHANNEL_DESCRIPTION
            }

            val notificationManager: NotificationManager =
                context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(channel)
        }
    }

    /**
     * Implementation of the method defined in Pigeon
     */
    override fun showNotification(payload: NotificationPayload) {
        val notificationId = payload.id.hashCode()

        val builder = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.ic_dialog_info)
            .setContentTitle(payload.title)
            .setContentText(payload.message)
            .setPriority(NotificationCompat.PRIORITY_DEFAULT)
            .setAutoCancel(true)

        with(NotificationManagerCompat.from(context)) {
            notify(notificationId, builder.build())
        }
    }

    /**
     * Request permissions (Android 13+)
     */
    override fun requestNotificationPermissions(callback: (Result<Boolean>) -> Unit) {
        callback(Result.success(true))
    }
}