import 'package:flutter/material.dart';

import '../../../../core/core.dart';

/// Widget displaying the post header with title
class PostHeader extends StatelessWidget {
  const PostHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryLight, AppColors.secondaryLight],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(title, style: AppTextStyles.heading1)],
        ),
      ),
    );
  }
}
