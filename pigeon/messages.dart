import 'package:pigeon/pigeon.dart';

// Pigeon Configuration
@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/pigeon/notification_api.g.dart',
    dartOptions: DartOptions(),
    kotlinOut: 'android/app/src/main/kotlin/com/example/posts_app/pigeon/NotificationApi.kt',
    kotlinOptions: KotlinOptions(package: 'com.example.posts_app.pigeon'),
    swiftOut: 'ios/Runner/NotificationApi.swift',
    swiftOptions: SwiftOptions(),
    dartPackageName: 'posts_app',
  ),
)
/// Payload to be sent from Flutter to the native code
class NotificationPayload {
  const NotificationPayload({required this.id, required this.title, required this.message});

  final String id;
  final String title;
  final String message;
}

/// API to be implemented on the NATIVE side
/// Flutter CALLS these methods, Native IMPLEMENTS them
@HostApi()
abstract class NotificationApi {
  /// Show local notification
  void showNotification(NotificationPayload payload);

  /// Request notification permissions
  @async
  bool requestNotificationPermissions();
}
