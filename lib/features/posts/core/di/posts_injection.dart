import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../posts.dart';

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

// === DOMAIN LAYER ===
/// Repositories
final postsRepositoryProvider = Provider<PostsRepository>((ref) {
  final remoteDataSource = ref.watch(postsRemoteDataSourceProvider);
  final adapter = ref.watch(postAdapterProvider);
  return PostsRepositoryImpl(remoteDataSource: remoteDataSource, postAdapter: adapter);
});

/// UseCases
final getPostsUseCaseProvider = Provider<GetPostsUseCase>((ref) {
  final repository = ref.watch(postsRepositoryProvider);
  return GetPostsUseCase(repository: repository);
});
