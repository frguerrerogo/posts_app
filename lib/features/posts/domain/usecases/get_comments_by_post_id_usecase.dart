import '../../posts.dart';

/// Use case for fetching comments of a specific post
class GetCommentsByPostIdUseCase {
  GetCommentsByPostIdUseCase({required this.repository});

  final PostsRepository repository;

  /// Calls the repository to fetch comments
  Future<List<Comment>> call(int postId) {
    return repository.getCommentsByPostId(postId);
  }
}
