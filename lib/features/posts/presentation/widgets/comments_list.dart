import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../posts.dart';

/// Widget to display a list of comments
class CommentsList extends ConsumerWidget {
  const CommentsList({super.key, required this.postId});

  final int postId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentsState = ref.watch(commentsProvider);

    if (commentsState.isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary)),
            SizedBox(height: 16),
            Text('Cargando comentarios...', style: AppTextStyles.loadingSmallText),
          ],
        ),
      );
    }

    if (commentsState.hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.warning),
            const SizedBox(height: 12),
            Text(
              'Error: ${commentsState.error}',
              style: AppTextStyles.errorMessage,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    if (commentsState.comments.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_outlined, size: 56, color: AppColors.textHint),
            SizedBox(height: 16),
            Text('Sin comentarios', style: AppTextStyles.emptyStateTitle),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: commentsState.comments.length,
      itemBuilder: (context, index) {
        final comment = commentsState.comments[index];
        return CommentTile(comment: comment);
      },
    );
  }
}
