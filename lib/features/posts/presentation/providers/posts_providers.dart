import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../posts.dart';

/// Internal marker to differentiate between "no value" and null
const _noValue = '_noValue_marker';

/// State class for posts list with loading and error states
class PostsState {
  /// Constructor
  const PostsState({
    this.posts = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
  });

  /// List of fetched posts
  final List<Post> posts;

  /// Loading state indicator
  final bool isLoading;

  /// Error message if request fails
  final String? error;

  /// Search query for filtering posts
  final String searchQuery;

  /// Check if state has an error
  bool get hasError => error != null && error!.isNotEmpty;

  /// Creates a copy with optionally replaced fields
  PostsState copyWith({
    List<Post>? posts,
    bool? isLoading,
    String? error = _noValue,
    String? searchQuery,
  }) {
    return PostsState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      error: error == _noValue ? this.error : error,
      searchQuery: searchQuery ?? this.searchQuery,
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
    /// Prevent race conditions
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final posts = await _getPostsUseCase();

      state = state.copyWith(isLoading: false, posts: posts);
    } on AppException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Unexpected error');
    }
  }

  /// Updates the search query
  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  /// Toggles the like status of a post and reflects it immediately
  void toggleLike(int postId) {
    state = state.copyWith(
      posts: state.posts
          .map((post) => post.id == postId ? post.copyWith(isLiked: !post.isLiked) : post)
          .toList(),
    );
  }
}

/// Provider exposing the posts notifier and state
final postsProvider = NotifierProvider<PostsNotifier, PostsState>(PostsNotifier.new);

/// Derived provider for filtered posts (performance optimized)
final filteredPostsProvider = Provider<List<Post>>((ref) {
  final state = ref.watch(postsProvider);

  if (state.searchQuery.isEmpty) return state.posts;

  final lowerQuery = state.searchQuery.toLowerCase();

  return state.posts.where((post) {
    return post.title.toLowerCase().contains(lowerQuery) ||
        post.body.toLowerCase().contains(lowerQuery);
  }).toList();
});
