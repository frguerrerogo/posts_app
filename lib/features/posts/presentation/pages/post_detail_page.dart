import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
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
        title: const Text('Detalles'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: GestureDetector(
                onTap: () async {
                  final useCase = ref.read(toggleLikeUseCaseProvider);
                  await useCase(post);
                  ref.read(postsProvider.notifier).toggleLike(widget.postId);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedScale(
                      scale: post.isLiked ? 1.3 : 1.0,
                      duration: const Duration(milliseconds: 300),
                      child: Icon(
                        post.isLiked ? Icons.favorite : Icons.favorite_border,
                        color: post.isLiked ? AppColors.like : Colors.white70,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: post.id == 0 ? const Center(child: Text('Post no encontrado')) : _buildBody(post),
    );
  }

  Widget _buildBody(Post post) {
    return CustomScrollView(
      slivers: [
        // Post Header
        SliverToBoxAdapter(child: PostHeader(title: post.title)),
        const SliverToBoxAdapter(child: SizedBox(height: 8)),
        // Post Body
        SliverToBoxAdapter(child: PostBody(body: post.body)),
        // Comments Section Title
        const SliverToBoxAdapter(child: SectionTitle(title: 'Comentarios')),
        // Comments List
        CommentsSection(postId: widget.postId),
        // Bottom Padding
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
