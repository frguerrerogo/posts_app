import 'package:flutter/material.dart';

/// Widget displaying the post header with title and like button
class PostHeader extends StatelessWidget {
  const PostHeader({
    super.key,
    required this.title,
    required this.isLiked,
    required this.onLikePressed,
  });

  final String title;
  final bool isLiked;
  final VoidCallback onLikePressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))],
      ),
    );
  }
}
