import 'package:flutter/material.dart';

import '../../../../core/core.dart';
import '../../posts.dart';

/// Displays a list of posts with refresh capability
class PostsListView extends StatelessWidget {
  const PostsListView({required this.posts, required this.onRefresh, super.key});

  /// List of posts to display
  final List<Post> posts;

  /// Callback when user pulls to refresh
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        color: AppColors.primary,
        child: const CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.article_outlined, size: 64, color: AppColors.textHint),
                    SizedBox(height: 16),
                    Text('No hay posts disponibles', style: AppTextStyles.emptyStateTitle),
                    SizedBox(height: 8),
                    Text('Intenta ajustar tu búsqueda', style: AppTextStyles.emptyStateSubtitle),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primary,
      child: ListView.builder(
        itemCount: posts.length,
        padding: const EdgeInsets.only(bottom: 16),
        itemBuilder: (context, index) => PostCard(post: posts[index]),
      ),
    );
  }
}
