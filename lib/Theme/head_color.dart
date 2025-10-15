import 'package:flutter/material.dart';

class HeadColor {
  static const Color primary = Color(0xFF424242);     // Charcoal Gray
  static const Color secondary = Color(0xFFFFC107);   // Amber Yellow
  static const Color error = Color(0xFFD32F2F);       // Red


  
  // Dynamic theme-aware text color
  static Color text(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF212121);
  }

  // Dynamic background color
  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF121212)
        : const Color(0xFFFAFAFA);
  }

  // Dynamic card color
  static Color card(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1E1E1E)
        : const Color(0xFFE0E0E0);
  }
}
