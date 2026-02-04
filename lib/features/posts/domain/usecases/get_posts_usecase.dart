import '../../posts.dart';

class GetPostsUseCase {
  GetPostsUseCase({required this.repository});

  final PostsRepository repository;

  Future<List<Post>> call() async {
    return await repository.getPosts();
  }
}
