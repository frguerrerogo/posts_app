import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../posts.dart';

/// State class for posts list with loading and error states
class PostsState {
  /// Constructor
  const PostsState({this.posts = const [], this.isLoading = false, this.error});

  /// List of fetched posts
  final List<Post> posts;

  /// Loading state indicator
  final bool isLoading;

  /// Error message if request fails
  final String? error;

  /// Creates a copy with optionally replaced fields
  PostsState copyWith({List<Post>? posts, bool? isLoading, String? error}) {
    return PostsState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Notifier that manages posts state and data fetching
class PostsNotifier extends Notifier<PostsState> {
  late final GetPostsUseCase _getPostsUseCase;

  @override
  PostsState build() {
    _getPostsUseCase = ref.watch(getPostsUseCaseProvider);
    return const PostsState();
  }

  /// Fetches posts from remote server and updates state
  Future<void> fetchPosts() async {
    state = state.copyWith(isLoading: true);

    try {
      final posts = await _getPostsUseCase();
      state = state.copyWith(isLoading: false, posts: posts);
    } on AppException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Unexpected error: $e');
    }
  }

  /// Clears the error message
  void clearError() {
    state = state.copyWith();
  }

  /// Resets state to initial empty state
  void reset() {
    state = const PostsState();
  }
}

/// Provider exposing the posts notifier and state
final postsProvider = NotifierProvider<PostsNotifier, PostsState>(() {
  return PostsNotifier();
});
