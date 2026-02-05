import '../../pigeon/notification_api.g.dart';

class NotificationService {
  NotificationService() : _notificationApi = NotificationApi();
  final NotificationApi _notificationApi;

  /// Request notification permissions
  Future<bool> requestPermissions() async {
    try {
      return await _notificationApi.requestNotificationPermissions();
    } catch (e) {
      return false;
    }
  }

  /// Show notification when a post is liked
  Future<void> showLikeNotification({required String postId, required String postTitle}) async {
    try {
      final payload = NotificationPayload(
        id: postId,
        title: '❤️ Te ha gustado',
        message: postTitle,
      );

      await _notificationApi.showNotification(payload);
    } catch (e) {
      // Notifications are "best effort"
    }
  }
}
