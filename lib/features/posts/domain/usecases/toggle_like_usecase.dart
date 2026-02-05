import '../../../../core/core.dart';
import '../../posts.dart';

class ToggleLikeUseCase {
  ToggleLikeUseCase({required this.repository, required this.notificationService});
  final PostsRepository repository;
  final NotificationService notificationService;

  Future<void> call(Post post) async {
    // Only show notification when liking (false -> true), not when unliking
    if (!post.isLiked) {
      await notificationService.showLikeNotification(
        postId: post.id.toString(),
        postTitle: post.title,
      );
    }
  }
}
