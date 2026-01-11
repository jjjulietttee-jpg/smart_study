import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Subject Colors (More vibrant)
  static const Color mathPrimary = Color(0xFF2563EB); // Stronger blue for Math
  static const Color mathPrimaryLight = Color(0xFF3B82F6);
  static const Color mathPrimaryDark = Color(0xFF1D4ED8);
  static const Color mathAccent = Color(0xFFDBEAFE); // Light blue accent
  static const Color mathGradientStart = Color(0xFF3B82F6);
  static const Color mathGradientEnd = Color(0xFF2563EB);

  static const Color physicsPrimary = Color(0xFF7C3AED); // Stronger purple for Physics
  static const Color physicsPrimaryLight = Color(0xFF8B5CF6);
  static const Color physicsPrimaryDark = Color(0xFF6D28D9);
  static const Color physicsAccent = Color(0xFFEDE9FE); // Light purple accent
  static const Color physicsGradientStart = Color(0xFF8B5CF6);
  static const Color physicsGradientEnd = Color(0xFF7C3AED);

  static const Color chemistryPrimary = Color(0xFF059669); // Stronger green for Chemistry
  static const Color chemistryPrimaryLight = Color(0xFF10B981);
  static const Color chemistryPrimaryDark = Color(0xFF047857);
  static const Color chemistryAccent = Color(0xFFD1FAE5); // Light green accent
  static const Color chemistryGradientStart = Color(0xFF10B981);
  static const Color chemistryGradientEnd = Color(0xFF059669);

  static const Color biologyPrimary = Color(0xFFDC2626); // Red for Biology
  static const Color biologyPrimaryLight = Color(0xFFEF4444);
  static const Color biologyPrimaryDark = Color(0xFFB91C1C);
  static const Color biologyAccent = Color(0xFFFEE2E2); // Light red accent
  static const Color biologyGradientStart = Color(0xFFEF4444);
  static const Color biologyGradientEnd = Color(0xFFDC2626);

  static const Color geographyPrimary = Color(0xFFD97706); // Orange for Geography
  static const Color geographyPrimaryLight = Color(0xFFF59E0B);
  static const Color geographyPrimaryDark = Color(0xFFB45309);
  static const Color geographyAccent = Color(0xFFFEF3C7); // Light orange accent
  static const Color geographyGradientStart = Color(0xFFF59E0B);
  static const Color geographyGradientEnd = Color(0xFFD97706);

  // Background Colors (Tinted, not pure white)
  static const Color scaffoldBg = Color(0xFFF8FAFC);
  static const Color scaffoldBgGradientStart = Color(0xFFF1F5F9);
  static const Color scaffoldBgGradientEnd = Color(0xFFE2E8F0);
  static const Color cardBg = Colors.white;
  static const Color cardBgSoft = Color(0xFFF8FAFC);

  // Gradient Colors (More visible)
  static const Color gradientStart = Color(0xFFEFF6FF); // Light blue tint
  static const Color gradientEnd = Color(0xFFDBEAFE); // Slightly stronger blue

  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);

  // Accent Colors (More vibrant)
  static const Color successGreen = Color(0xFF059669);
  static const Color successGreenLight = Color(0xFF10B981);
  static const Color successGreenAccent = Color(0xFFD1FAE5);
  static const Color errorRed = Color(0xFFDC2626);
  static const Color errorRedLight = Color(0xFFEF4444);
  static const Color errorRedAccent = Color(0xFFFEE2E2);

  // Neutral Colors
  static const Color white = Colors.white;
  static const Color black = Color(0xFF0F172A);
  static const Color greyLight = Color(0xFFF1F5F9);
  static const Color greyMedium = Color(0xFFCBD5E1);
  static const Color greyDark = Color(0xFF64748B);

  // Shadow & Effects (Stronger)
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x40000000);
  static const Color shadowStrong = Color(0x60000000);
  static const Color glowBlue = Color(0x403B82F6);
  static const Color glowPurple = Color(0x408B5CF6);
  static const Color glowGreen = Color(0x4010B981);

  // Legacy compatibility (for navigation)
  static const Color whiteColor = white;
  static const Color blackColor = black;
  static const Color scaffoldBgColor = scaffoldBg;
  static const Color primaryColor = mathPrimary;
  static const Color primaryColor50 = Color.fromARGB(128, 59, 130, 246);
  static const Color shadowBlack12 = Color.fromARGB(31, 0, 0, 0);
}

