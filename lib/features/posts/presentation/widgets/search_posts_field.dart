import 'package:flutter/material.dart';

/// Search field for filtering posts by title or content
class SearchPostsField extends StatefulWidget {
  const SearchPostsField({required this.onChanged, super.key});

  /// Callback when search query changes
  final ValueChanged<String> onChanged;

  @override
  State<SearchPostsField> createState() => _SearchPostsFieldState();
}

class _SearchPostsFieldState extends State<SearchPostsField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _controller.clear();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          hintText: 'Buscar por título o contenido...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(icon: const Icon(Icons.clear), onPressed: _clearSearch)
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onChanged: (value) {
          setState(() {});
          widget.onChanged(value);
        },
      ),
    );
  }
}
