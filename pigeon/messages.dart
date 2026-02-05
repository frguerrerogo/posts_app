import 'package:pigeon/pigeon.dart';

// Configuración de Pigeon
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
/// Payload que se enviará desde Flutter hacia el código nativo
class NotificationPayload {
  const NotificationPayload({required this.id, required this.title, required this.message});

  final String id;
  final String title;
  final String message;
}

/// API que será implementada en el lado NATIVO
/// Flutter LLAMA a estos métodos, Nativo los IMPLEMENTA
@HostApi()
abstract class NotificationApi {
  /// Muestra una notificación local
  void showNotification(NotificationPayload payload);

  /// Solicita permisos de notificación (principalmente para iOS)
  @async
  bool requestNotificationPermissions();
}
