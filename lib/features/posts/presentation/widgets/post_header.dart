import 'package:flutter/material.dart';

/// Widget displaying the post header with title
class PostHeader extends StatelessWidget {
  const PostHeader({super.key, required this.title});

  final String title;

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
