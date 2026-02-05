import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../posts.dart';

/// Page displaying the details of a single post
class PostDetailPage extends ConsumerStatefulWidget {
  const PostDetailPage({super.key, required this.postId});

  final int postId;

  @override
  ConsumerState<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends ConsumerState<PostDetailPage> {
  @override
  void initState() {
    super.initState();
    // Fetch comments when the page is initialized
    Future.microtask(() {
      ref.read(commentsProvider.notifier).fetchComments(widget.postId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final postsState = ref.watch(postsProvider);
    final post = postsState.posts.firstWhere(
      (p) => p.id == widget.postId,
      orElse: () => const Post(id: 0, userId: 0, title: 'Not Found', body: ''),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Detail'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              final useCase = ref.read(toggleLikeUseCaseProvider);
              await useCase(post);
              ref.read(postsProvider.notifier).toggleLike(widget.postId);
            },
            icon: Icon(
              post.isLiked ? Icons.favorite : Icons.favorite_border,
              color: post.isLiked ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
      body: post.id == 0 ? const Center(child: Text('Post not found')) : _buildBody(post),
    );
  }

  Widget _buildBody(Post post) {
    return CustomScrollView(
      slivers: [
        // Post Header
        SliverToBoxAdapter(child: PostHeader(title: post.title)),
        // Post Body
        SliverToBoxAdapter(child: PostBody(body: post.body)),
        // Comments Section Title
        const SliverToBoxAdapter(child: SectionTitle(title: 'Comments')),
        // Comments List
        CommentsSection(postId: widget.postId),
        // Bottom Padding
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
      ],
    );
  }
}
