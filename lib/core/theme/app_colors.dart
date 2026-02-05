import 'package:flutter/material.dart';

/// Centralized color palette for the application
class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color secondary = Color(0xFF8B5CF6); // Purple
  static const Color accent = Color(0xFFEC4899); // Pink

  // Semantic colors
  static const Color success = Color(0xFF10B981); // Green
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFEF4444); // Red
  static const Color like = Color(0xFFEF4444); // Red for likes

  // Neutral colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;

  // Transparent variants
  static Color primaryLight = const Color(0xFF6366F1).withValues(alpha: 0.1);
  static Color secondaryLight = const Color(0xFF8B5CF6).withValues(alpha: 0.1);
  static Color primaryOpaque15 = const Color(0xFF6366F1).withValues(alpha: 0.15);

  // Text colors
  static const Color textDark = Color(0xFF1F2937); // Dark gray for text
  static const Color textLight = Color(0xFF6B7280); // Light gray for secondary text
  static const Color textHint = Color(0xFF9CA3AF); // Hint text color

  // Background colors
  static Color bgLight = Colors.grey[50] ?? const Color(0xFFFAFAFA);
  static Color bgLighter = Colors.grey[100] ?? const Color(0xFFF3F4F6);
  static Color borderLight = Colors.grey[200] ?? const Color(0xFFE5E7EB);
}
