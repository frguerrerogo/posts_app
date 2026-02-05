import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../posts.dart';

/// Widget displaying the list of comments with loading and error states
class CommentsSection extends ConsumerWidget {
  const CommentsSection({super.key, required this.postId});

  final int postId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentsState = ref.watch(commentsProvider);

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        if (commentsState.isLoading && index == 0) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: SizedBox(
                height: 28,
                width: 28,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }

        if (commentsState.hasError && index == 0) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Error: ${commentsState.error}'),
          );
        }

        if (commentsState.comments.isEmpty && index == 0) {
          return const Padding(padding: EdgeInsets.all(16), child: Text('No comments available'));
        }

        final comment = commentsState.comments[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CommentTile(comment: comment),
        );
      }, childCount: commentsState.comments.isEmpty ? 1 : commentsState.comments.length),
    );
  }
}
