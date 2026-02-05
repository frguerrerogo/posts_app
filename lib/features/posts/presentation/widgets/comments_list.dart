import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../posts.dart';

/// Widget to display a list of comments
class CommentsList extends ConsumerWidget {
  const CommentsList({super.key, required this.postId});

  final int postId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentsState = ref.watch(commentsProvider);

    if (commentsState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (commentsState.hasError) {
      return Center(child: Text('Error: ${commentsState.error}'));
    }

    if (commentsState.comments.isEmpty) {
      return const Center(child: Text('No comments available'));
    }

    return ListView.builder(
      itemCount: commentsState.comments.length,
      itemBuilder: (context, index) {
        final comment = commentsState.comments[index];
        return CommentTile(comment: comment);
      },
    );
  }
}
