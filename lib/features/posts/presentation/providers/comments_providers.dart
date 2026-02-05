import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../posts.dart';

/// Internal marker to differentiate between "no value" and null
const _noValue = '_noValue_marker';

/// State class for comments with loading and error states
class CommentsState {
  /// Constructor
  const CommentsState({this.comments = const [], this.isLoading = false, this.error});

  /// List of fetched comments
  final List<Comment> comments;

  /// Loading state indicator
  final bool isLoading;

  /// Error message if request fails
  final String? error;

  /// Check if state has an error
  bool get hasError => error != null && error!.isNotEmpty;

  /// Creates a copy with optionally replaced fields
  CommentsState copyWith({List<Comment>? comments, bool? isLoading, String? error = _noValue}) {
    return CommentsState(
      comments: comments ?? this.comments,
      isLoading: isLoading ?? this.isLoading,
      error: error == _noValue ? this.error : error,
    );
  }
}

/// Notifier that manages comments state and data fetching
class CommentsNotifier extends Notifier<CommentsState> {
  late final GetCommentsByPostIdUseCase _getCommentsByPostIdUseCase;

  @override
  CommentsState build() {
    _getCommentsByPostIdUseCase = ref.watch(getCommentsByPostIdUseCaseProvider);
    return const CommentsState();
  }

  /// Fetches comments for a specific post
  Future<void> fetchComments(int postId) async {
    /// Prevent race conditions
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final comments = await _getCommentsByPostIdUseCase(postId);
      state = state.copyWith(isLoading: false, comments: comments);
    } on AppException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Unexpected error');
    }
  }
}

/// Provider exposing the comments notifier and state
final commentsProvider = NotifierProvider<CommentsNotifier, CommentsState>(CommentsNotifier.new);
