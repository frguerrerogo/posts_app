import '../../posts.dart';

class PostsRepositoryImpl implements PostsRepository {
  PostsRepositoryImpl({required this.remoteDataSource, required this.postAdapter});

  final PostsRemoteDataSource remoteDataSource;
  final PostAdapter postAdapter;

  @override
  Future<List<Post>> getPosts() async {
    final postModels = await remoteDataSource.getPosts();
    return postAdapter.modelsToEntities(postModels);
  }
}
