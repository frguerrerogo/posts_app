import 'package:flutter/material.dart';

/// Widget displaying the post body content
class PostBody extends StatelessWidget {
  const PostBody({super.key, required this.body});

  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(body, style: const TextStyle(fontSize: 16, height: 1.5)),
    );
  }
}
