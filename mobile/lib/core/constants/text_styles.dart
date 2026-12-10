import 'package:flutter/material.dart';

/// Named text styles for a few repeated cases. Prefer the Material 3
/// [TextTheme] from `Theme.of(context)` for most text.
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w800,
    height: 1.2,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle bodyMuted = TextStyle(
    fontSize: 14,
    height: 1.4,
    color: Color(0xFF5F6B6B),
  );
}
