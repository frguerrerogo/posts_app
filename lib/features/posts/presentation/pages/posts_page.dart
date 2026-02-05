import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../posts.dart';

/// Page displaying list of posts with search functionality
class PostsPage extends ConsumerStatefulWidget {
  const PostsPage({super.key});

  @override
  ConsumerState<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends ConsumerState<PostsPage> {
  @override
  void initState() {
    super.initState();
    // Load posts when the page starts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(postsProvider.notifier).fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final postsState = ref.watch(postsProvider);
    final filteredPosts = ref.watch(filteredPostsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Posts'), elevation: 0),
      body: Column(
        children: [
          Container(
            color: AppColors.primary,
            child: SearchPostsField(
              onChanged: (value) {
                ref.read(postsProvider.notifier).updateSearchQuery(value);
              },
            ),
          ),
          Expanded(child: _buildBody(postsState, filteredPosts)),
        ],
      ),
    );
  }

  /// Builds the appropriate body widget based on state
  Widget _buildBody(PostsState state, List<Post> filteredPosts) {
    if (state.isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary)),
            SizedBox(height: 16),
            Text('Cargando posts...', style: AppTextStyles.loadingText),
          ],
        ),
      );
    }

    if (state.hasError) {
      return PostsErrorWidget(
        error: state.error!,
        onRetry: () => ref.read(postsProvider.notifier).fetchPosts(),
      );
    }

    return PostsListView(
      posts: filteredPosts,
      onRefresh: () => ref.read(postsProvider.notifier).fetchPosts(),
    );
  }
}
