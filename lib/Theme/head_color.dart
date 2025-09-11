import 'package:flutter/material.dart';

class HeadColor {
  // Static values (non-theme-specific)
  static const Color primary = Color(0xFF424242);     // Charcoal Gray
  static const Color secondary = Color(0xFFFFC107);   // Amber Yellow
  static const Color error = Color(0xFFD32F2F);       // Red

  // Dynamic theme-aware text color
  static Color text(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF212121); // Almost Black for light mode
  }

  // Dynamic background color
  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF121212) // Dark gray
        : const Color(0xFFFAFAFA); // Off-white
  }

  // Dynamic card color
  static Color card(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1E1E1E) // Slightly lighter dark
        : const Color(0xFFE0E0E0); // Light gray
  }
}
