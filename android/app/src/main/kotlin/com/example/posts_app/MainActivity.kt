package com.example.posts_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import com.example.posts_app.pigeon.NotificationApi
import com.example.posts_app.pigeon.NotificationApiImpl

class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Registrar la implementación de Pigeon
        NotificationApi.setUp(
            flutterEngine.dartExecutor.binaryMessenger,
            NotificationApiImpl(this)
        )
    }
}