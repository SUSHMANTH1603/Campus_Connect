import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF6A5AE0);

  // Light Theme
  static const Color lightBackground = Color(0xFFF0F0F8);
  static const Color lightSurface = Colors.white;
  static const Color lightPrimaryText = Color(0xFF333333);
  static const Color lightSecondaryText = Color(0xFF666666);

  // Dark Theme
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E2C);
  static const Color darkPrimaryText = Color(0xFFFFFFFF);
  static const Color darkSecondaryText = Color(0xFFB0B0C0);

  // Content Specific Colors
  static const Color contentColorBlue = Color(0xFF3B82F6);
  static const Color contentColorGreen = Color(0xFF10B981);
  static const Color contentColorOrange = Color(0xFFF59E0B);
  static const Color contentColorRed = Color(0xFFEF4444);
  static const Color contentColorCyan = Color(0xFF06B6D4);
  static const Color contentColorPink = Color(0xFFEC4899);

  // Tile Colors from Reference
  static const Color tileGreen = Color(0xFFE0F2E9);
  static const Color tileGreenIcon = Color(0xFF34A853);
  static const Color tilePink = Color(0xFFFCE8EC);
  static const Color tilePinkIcon = Color(0xFFE54E7A);
  static const Color tilePurple = Color(0xFFEAE8FD);
  static const Color tilePurpleIcon = Color(0xFF6A5AE0);
  static const Color tileLightBlue = Color(0xFFE2F3FC);
  static const Color tileLightBlueIcon = Color(0xFF4285F4);
  static const Color tileOrange = Color(0xFFFFF3E0);
  static const Color tileOrangeIcon = Color(0xFFF57C00);

  // NEW: List of colors for dynamic assignment in schedules
  static const List<Color> contentColors = [
    contentColorBlue,
    contentColorGreen,
    contentColorOrange,
    contentColorRed,
    contentColorCyan,
    contentColorPink,
  ];
}

