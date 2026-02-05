import 'package:flutter/material.dart';

import '../../../../core/core.dart';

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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          hintText: 'Buscar posts...',
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: _clearSearch,
                  child: const Icon(Icons.close, size: 20, color: AppColors.textHint),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: AppColors.bgLighter,
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          hintStyle: AppTextStyles.hint,
        ),
        onChanged: (value) {
          setState(() {});
          widget.onChanged(value);
        },
      ),
    );
  }
}
