import 'package:flutter/material.dart';

import '../../../../core/core.dart';

/// Widget displaying the post body content
class PostBody extends StatelessWidget {
  const PostBody({super.key, required this.body});

  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Text(body, style: AppTextStyles.bodyLarge),
    );
  }
}
