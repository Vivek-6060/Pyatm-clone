import 'package:flutter/material.dart';

class AppColors {
  // Main Backgrounds — matched from screenshot
  static const Color background = Color(0xFF14151D);        // Dark navy-black between sections
  static const Color cardBackground = Color(0xFF1E1F28);    // Slightly lighter card surface
  static const Color secondaryCardBackground = Color(0xFF252730); // Sub-card surfaces

  // Brand Blues
  static const Color paytmBlue = Color(0xFF00B9F5);         // Paytm cyan-blue brand
  static const Color deepBlue = Color(0xFF1A4DA8);          // UPI circle deep navy-blue
  static const Color darkBlue = Color(0xFF0B5DA5);
  static const Color activeBlue = Color(0xFF0066C0);
  static const Color billPayBlue = Color(0xFF1A3B8F);       // Bill Pay banner blue

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8C8E97);
  static const Color textGrey = Color(0xFFAFB1BA);
  static const Color textDark = Color(0xFF1A1A1A);

  // Specific UI Accents
  static const Color avatarBackground = Color(0xFF3EB489);  // Green-teal avatar
  static const Color avatarText = Color(0xFF004D40);
  static const Color chevronBlue = Color(0xFF00B9F5);

  // Divider / border subtle
  static const Color divider = Color(0xFF2A2B32);

  // Custom Card Gradients (Free Tools)
  static const List<Color> cibilGradient = [
    Color(0xFF0A2018), // Deep forest green
    Color(0xFF143528),
  ];

  static const List<Color> goldGradient = [
    Color(0xFF231B0C), // Dark warm gold
    Color(0xFF332610),
  ];

  static const List<Color> spendsGradient = [
    Color(0xFF231219), // Dark wine/plum
    Color(0xFF3A1D25),
  ];

  // Bill Pay Banner Blue Gradient
  static const List<Color> billPayGradient = [
    Color(0xFF0E2A7A),
    Color(0xFF1A3B9F),
  ];
}
