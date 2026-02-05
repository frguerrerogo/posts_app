import 'package:flutter/material.dart';

import '../../../../core/router/app_routes.dart';
import '../../domain/entities/post.dart';

/// Reusable post card widget
class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        onTap: () => PostDetailRoute(id: post.id).push(context),
        title: Text(
          post.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            post.body,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14),
          ),
        ),
        trailing: Icon(
          post.isLiked ? Icons.favorite : Icons.favorite_border,
          color: post.isLiked ? Colors.red : Colors.grey,
          size: 28,
        ),
      ),
    );
  }
}
