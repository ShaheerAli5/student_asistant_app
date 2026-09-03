import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary & Secondary Brand Colors (Minimal Slate & Warm Amber)
  static const Color primary = Color(0xFF0F172A); // Deep Slate
  static const Color primaryLight = Color(0xFF334155);
  static const Color primaryDark = Color(0xFF020617);

  static const Color secondary = Color(0xFFD97706); // Warm Amber Accent
  static const Color secondaryLight = Color(0xFFF59E0B);

  // Light Theme Palette
  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE2E8F0);

  // Dark Theme Palette
  static const Color backgroundDark = Color(0xFF090D16);
  static const Color surfaceDark = Color(0xFF131C2E);
  static const Color cardDark = Color(0xFF131C2E);
  static const Color borderDark = Color(0xFF243248);

  // Typography Colors Light
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF475569);
  static const Color textMutedLight = Color(0xFF9CA3AF);

  // Typography Colors Dark
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);

  // Status & Feedback Colors
  static const Color success = Color(0xFF059669);
  static const Color successLight = Color(0xFFD1FAE5);

  static const Color warning = Color(0xFFD97706);
  static const Color warningLight = Color(0xFFFEF3C7);

  static const Color error = Color(0xFFE11D48);
  static const Color errorLight = Color(0xFFFFE4E6);

  static const Color info = Color(0xFF0284C7);
  static const Color infoLight = Color(0xFFE0F2FE);

  // Priority Colors
  static const Color priorityHigh = Color(0xFFE11D48);
  static const Color priorityMedium = Color(0xFFD97706);
  static const Color priorityLow = Color(0xFF059669);

  // Shimmer / Skeleton
  static const Color shimmerBaseLight = Color(0xFFE2E8F0);
  static const Color shimmerHighlightLight = Color(0xFFF1F5F9);
  static const Color shimmerBaseDark = Color(0xFF243248);
  static const Color shimmerHighlightDark = Color(0xFF334155);
}
