import 'package:flutter/material.dart';

/// App color palette following luxury design principles
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color gold = Color(0xFFFFD700);
  static const Color primaryButtonGold = Color(
    0xFFFFC245,
  ); // From Figma btn-primary
  static const Color secondaryButtonDark = Color(
    0xFF33283B,
  ); // From Figma btn-secondary
  static const Color purple = Color(0xFF6B46C1);
  static const Color emerald = Color(0xFF10B981);
  static const Color glassButtonBg = Color(
    0xBAFFFFFF,
  ); // Glass button background
  static const Color orangeAccent = Color(
    0xFFF7B133,
  ); // For decorative elements

  // Neutral Colors
  static const Color dark = Color(0xFF1A1A1A);
  static const Color darkGrey = Color(0xFF2D2D2D);
  static const Color mediumGrey = Color(0xFF4A4A4A);
  static const Color lightGrey = Color(0xFF9CA3AF);
  static const Color white = Color(0xFFFFFFFF);

  // Background Colors
  static const Color primaryBackground = Color(0xFF1A1625); // Deep purple navy
  static const Color secondaryBackground = Color(0xFF2D2142); // Medium purple
  static const Color cardBackground = Color(
    0x30FFFFFF,
  ); // Semi-transparent white for glass effect

  // Text Colors
  static const Color primaryText = white;
  static const Color secondaryText = lightGrey;
  static const Color accentText = gold;

  // Status Colors
  static const Color success = emerald;
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = purple;

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [gold, Color(0xFFFFA500)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [purple, Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient emeraldGradient = LinearGradient(
    colors: [emerald, Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
