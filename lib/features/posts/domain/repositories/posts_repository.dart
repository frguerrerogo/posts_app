import '../../posts.dart';

abstract class PostsRepository {
  Future<List<Post>> getPosts();
}
