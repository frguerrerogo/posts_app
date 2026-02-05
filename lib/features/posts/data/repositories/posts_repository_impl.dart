import '../../../../core/core.dart';
import '../../posts.dart';

class PostsRepositoryImpl implements PostsRepository {
  PostsRepositoryImpl({
    required this.remoteDataSource,
    required this.postAdapter,
    required this.commentAdapter,
  });

  final PostsRemoteDataSource remoteDataSource;
  final PostAdapter postAdapter;
  final CommentAdapter commentAdapter;

  @override
  Future<List<Post>> getPosts() async {
    try {
      final models = await remoteDataSource.getPosts();
      return postAdapter.modelsToEntities(models);
    } on AppException {
      rethrow;
    } catch (e) {
      throw ApiException(message: 'Unexpected error: $e');
    }
  }

  @override
  Future<List<Comment>> getCommentsByPostId(int postId) async {
    try {
      final models = await remoteDataSource.getCommentsByPostId(postId);
      return commentAdapter.modelsToEntities(models);
    } on AppException {
      rethrow;
    } catch (e) {
      throw ApiException(message: 'Unexpected error: $e');
    }
  }
}
