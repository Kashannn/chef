import 'package:flutter/material.dart';

class AppColors {
  // ----------------------------------------------------------------
  // CORE BRAND
  // ----------------------------------------------------------------

  // Primary Accent: Roasted Tomato / Terracotta
  static const Color primary = Color(0xFFE05C3E);
  static const Color primaryDark = Color(0xFFC2452A);
  static const Color primaryLight = Color(0xFFF47B52);

  // Secondary Accent: Fresh Basil Green
  static const Color secondary = Color(0xFF4A8F66);
  static const Color secondaryDark = Color(0xFF36774F);
  static const Color secondaryLight = Color(0xFF6FB088);

  // Background: Warm Alabaster Linen
  static const Color background = Color(0xFFFDFBFA);
  static const Color backgroundWarm = Color(0xFFFFF6EF);

  // Card Background: Pure White
  static const Color cardBg = Color(0xFFFFFFFF);

  // Espresso canvas (used by scanner / dark surfaces)
  static const Color espresso = Color(0xFF2E211E);
  static const Color espressoDeep = Color(0xFF211512);

  // Text Primary: Dark Coffee Bean
  static const Color textPrimary = Color(0xFF2E211E);

  // Text Secondary: Muted Cocoa
  static const Color textSecondary = Color(0xFF7E716D);

  // Card Border: Soft Sand Dust
  static const Color border = Color(0xFFF3ECE3);

  // Shadow Glow: Very soft, diffused terracotta-tinted drop shadow
  static const Color shadowGlow = Color(0x06E05C3E);

  // Medina Gold: A warm gold accent
  static const Color medinaGold = Color(0xFFE5A93B);
  static const Color medinaGoldLight = Color(0xFFF2C46A);

  // ----------------------------------------------------------------
  // GRADIENTS
  // ----------------------------------------------------------------

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFF47B52), Color(0xFFE05C3E), Color(0xFFCE4A2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFF6FB088), Color(0xFF4A8F66)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFF2C46A), Color(0xFFE5A93B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Soft, warm page backdrop
  static const LinearGradient warmBackground = LinearGradient(
    colors: [Color(0xFFFFF8F3), Color(0xFFFDFBFA), Color(0xFFFBF4EE)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Dark espresso backdrop for the scanner
  static const LinearGradient espressoBackground = LinearGradient(
    colors: [Color(0xFF35251F), Color(0xFF211512)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Glassy white card sheen
  static const LinearGradient cardSheen = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFFFFBF8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ----------------------------------------------------------------
  // ELEVATION / SHADOWS
  // ----------------------------------------------------------------

  // Soft resting shadow for cards
  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: const Color(0xFFE05C3E).withOpacity(0.06),
      blurRadius: 24,
      spreadRadius: 0,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      blurRadius: 8,
      spreadRadius: 0,
      offset: const Offset(0, 2),
    ),
  ];

  // Stronger lifted shadow for hero surfaces
  static List<BoxShadow> liftedShadow = [
    BoxShadow(
      color: const Color(0xFFE05C3E).withOpacity(0.10),
      blurRadius: 34,
      spreadRadius: 0,
      offset: const Offset(0, 16),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  // Colored glow used under gradient buttons
  static List<BoxShadow> glow(Color color, {double opacity = 0.35}) => [
        BoxShadow(
          color: color.withOpacity(opacity),
          blurRadius: 22,
          spreadRadius: -2,
          offset: const Offset(0, 10),
        ),
      ];
}
