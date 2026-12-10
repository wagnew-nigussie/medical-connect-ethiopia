import 'package:flutter/material.dart';

/// Central color tokens. The app primarily uses a Material 3 ColorScheme
/// generated from [seed] in `theme.dart`; these tokens are for cases where a
/// named color is clearer than a scheme role.
class AppColors {
  AppColors._();

  static const Color seed = Color(0xFF00897B); // teal 600
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFED6C02);
  static const Color danger = Color(0xFFC62828);
  static const Color info = Color(0xFF0277BD);

  static const Color surfaceSoft = Color(0xFFF6FAFA);
}
