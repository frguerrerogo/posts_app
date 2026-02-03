import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) {
          final postId = index + 1;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(child: Text('$postId')),
              title: Text('Post #$postId'),
              subtitle: Text('Descripción del post $postId'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => context.go('/posts/$postId'),
            ),
          );
        },
      ),
    );
  }
}
