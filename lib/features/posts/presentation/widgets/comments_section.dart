import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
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
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Column(
              children: [
                SizedBox(
                  height: 32,
                  width: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
                SizedBox(height: 16),
                Text('Cargando comentarios...', style: AppTextStyles.loadingSmallText),
              ],
            ),
          );
        }

        if (commentsState.hasError && index == 0) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(Icons.error_outline, size: 48, color: AppColors.warning),
                SizedBox(height: 12),
                Text('Error al cargar comentarios', style: AppTextStyles.errorTitle),
              ],
            ),
          );
        }

        if (commentsState.comments.isEmpty && index == 0) {
          return const Padding(
            padding: EdgeInsets.all(40),
            child: Column(
              children: [
                Icon(Icons.chat_outlined, size: 56, color: AppColors.textHint),
                SizedBox(height: 16),
                Text('Sin comentarios aún', style: AppTextStyles.emptyStateTitle),
              ],
            ),
          );
        }

        final comment = commentsState.comments[index];
        return CommentTile(comment: comment);
      }, childCount: commentsState.comments.isEmpty ? 1 : commentsState.comments.length),
    );
  }
}
