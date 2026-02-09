import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../features/posts/posts.dart';
import '../../core.dart';

// === DATA LAYER ===
/// DataSources
final postsRemoteDataSourceProvider = Provider<PostsRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return PostsRemoteDataSourceImpl(dio: dio);
});

/// Adapters
final postAdapterProvider = Provider<PostAdapter>((ref) {
  return PostAdapter();
});

final commentAdapterProvider = Provider<CommentAdapter>((ref) {
  return CommentAdapter();
});

// === DOMAIN LAYER ===
/// Repositories
final postsRepositoryProvider = Provider<PostsRepository>((ref) {
  final remoteDataSource = ref.watch(postsRemoteDataSourceProvider);
  final postAdapter = ref.watch(postAdapterProvider);
  final commentAdapter = ref.watch(commentAdapterProvider);
  return PostsRepositoryImpl(
    remoteDataSource: remoteDataSource,
    postAdapter: postAdapter,
    commentAdapter: commentAdapter,
  );
});

/// UseCases
final getPostsUseCaseProvider = Provider<GetPostsUseCase>((ref) {
  final repository = ref.watch(postsRepositoryProvider);
  return GetPostsUseCase(repository: repository);
});

final getCommentsByPostIdUseCaseProvider = Provider<GetCommentsByPostIdUseCase>((ref) {
  final repository = ref.watch(postsRepositoryProvider);
  return GetCommentsByPostIdUseCase(repository: repository);
});

final toggleLikeUseCaseProvider = Provider<ToggleLikeUseCase>((ref) {
  final repository = ref.watch(postsRepositoryProvider);
  final notificationService = ref.watch(notificationServiceProvider);
  return ToggleLikeUseCase(repository: repository, notificationService: notificationService);
});

/// Grouped UseCases (optional convenience)
class PostsUseCases {
  PostsUseCases({
    required this.getPosts,
    required this.getCommentsByPostId,
    required this.toggleLike,
  });

  final GetPostsUseCase getPosts;
  final GetCommentsByPostIdUseCase getCommentsByPostId;
  final ToggleLikeUseCase toggleLike;
}

final postsUseCasesProvider = Provider<PostsUseCases>((ref) {
  return PostsUseCases(
    getPosts: ref.watch(getPostsUseCaseProvider),
    getCommentsByPostId: ref.watch(getCommentsByPostIdUseCaseProvider),
    toggleLike: ref.watch(toggleLikeUseCaseProvider),
  );
});
