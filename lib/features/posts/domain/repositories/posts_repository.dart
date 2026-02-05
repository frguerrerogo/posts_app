import '../../posts.dart';

abstract class PostsRepository {
  Future<List<Post>> getPosts();
  Future<List<Comment>> getCommentsByPostId(int postId);
}
