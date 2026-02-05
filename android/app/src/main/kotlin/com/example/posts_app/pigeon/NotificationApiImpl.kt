package com.example.posts_app.pigeon

import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import com.example.posts_app.MainActivity
import com.example.posts_app.R

class NotificationApiImpl(private val context: Context) : NotificationApi {

    companion object {
        private const val CHANNEL_ID = "post_likes_channel"
        private const val CHANNEL_NAME = "Post Likes"
        private const val CHANNEL_DESCRIPTION = "Notifications for post likes"
        private const val PERMISSION_REQUEST_CODE = 100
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
        try {
            val notificationId = payload.id.hashCode()

            val builder = NotificationCompat.Builder(context, CHANNEL_ID)
                .setSmallIcon(android.R.drawable.ic_dialog_info)
                .setContentTitle(payload.title)
                .setContentText(payload.message)
                .setPriority(NotificationCompat.PRIORITY_HIGH)
                .setDefaults(NotificationCompat.DEFAULT_ALL)
                .setAutoCancel(true)

            val notificationManager = NotificationManagerCompat.from(context)

            if (!notificationManager.areNotificationsEnabled()) {
                return
            }

            notificationManager.notify(notificationId, builder.build())
        } catch (e: Exception) {
            Log.e("NotificationAPI", "Error: ${e.message}")
        }
    }

    /**
     * Request permissions (Android 13+)
     */
    override fun requestNotificationPermissions(callback: (Result<Boolean>) -> Unit) {
        // For Android versions below 13, permissions are already granted
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            callback(Result.success(true))
            return
        }

        val permission = Manifest.permission.POST_NOTIFICATIONS
        val hasPermission = ContextCompat.checkSelfPermission(
            context,
            permission
        ) == PackageManager.PERMISSION_GRANTED

        if (hasPermission) {
            callback(Result.success(true))
            return
        }

        try {
            val activity = context as? MainActivity
            if (activity != null) {
                ActivityCompat.requestPermissions(
                    activity,
                    arrayOf(permission),
                    PERMISSION_REQUEST_CODE
                )
                callback(Result.success(true))
            } else {
                callback(Result.success(false))
            }
        } catch (e: Exception) {
            Log.e("NotificationAPI", "Error: ${e.message}")
            callback(Result.success(false))
        }
    }
}