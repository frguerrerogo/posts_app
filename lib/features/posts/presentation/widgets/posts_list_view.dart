import 'package:flutter/material.dart';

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
      return const Center(child: Text('No posts available'));
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) => PostCard(post: posts[index]),
      ),
    );
  }
}
