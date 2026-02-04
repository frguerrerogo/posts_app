import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../posts.dart';

/// Page displaying list of posts
class PostsPage extends ConsumerWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsState = ref.watch(postsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Posts'), centerTitle: true),
      body: postsState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : postsState.error != null
          ? PostsErrorWidget(
              error: postsState.error!,
              onRetry: () => ref.read(postsProvider.notifier).fetchPosts(),
            )
          : postsState.posts.isEmpty
          ? const Center(child: Text('No posts available'))
          : RefreshIndicator(
              onRefresh: () => ref.read(postsProvider.notifier).fetchPosts(),
              child: ListView.builder(
                itemCount: postsState.posts.length,
                itemBuilder: (context, index) => PostCard(post: postsState.posts[index]),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(postsProvider.notifier).fetchPosts(),
        tooltip: 'Refresh',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
