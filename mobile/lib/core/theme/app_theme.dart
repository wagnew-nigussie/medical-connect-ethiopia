import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF006D77);
  static const Color primaryVariant = Color(0xFF004D52);
  static const Color secondaryColor = Color(0xFF83C5BE);
  static const Color secondaryVariant = Color(0xFF52B69A);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color errorColor = Color(0xFFD32F2F);
  static const Color successColor = Color(0xFF388E3C);
  static const Color warningColor = Color(0xFFF57C00);
  static const Color infoColor = Color(0xFF1976D2);
  
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFF000000);
  static const Color onBackground = Color(0xFF1C1B1F);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color onError = Color(0xFFFFFFFF);
  
  static const Color outlineColor = Color(0xFF79747E);
  static const Color outlineVariantColor = Color(0xFFCAC4D0);
  static const Color dividerColor = Color(0xFFCAC4D0);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      onPrimary: onPrimary,
      primaryContainer: secondaryColor,
      onPrimaryContainer: Color(0xFF002124),
      secondary: secondaryColor,
      onSecondary: onSecondary,
      secondaryContainer: Color(0xFF003D3F),
      onSecondaryContainer: Color(0xFFD6F6F4),
      tertiary: secondaryVariant,
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFF003B2D),
      onTertiaryContainer: Color(0xFFA6F3D8),
      error: errorColor,
      onError: onError,
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      background: backgroundColor,
      onBackground: onBackground,
      surface: surfaceColor,
      onSurface: onSurface,
      surfaceVariant: Color(0xFFDBE5E6),
      onSurfaceVariant: Color(0xFF3F494A),
      outline: outlineColor,
      outlineVariant: outlineVariantColor,
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF2F3031),
      onInverseSurface: Color(0xFFF1F0F4),
      inversePrimary: Color(0xFF76E8F4),
    ),
    scaffoldBackgroundColor: backgroundColor,
    cardColor: surfaceColor,
    dividerColor: dividerColor,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 1,
      backgroundColor: surfaceColor,
      foregroundColor: onSurface,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: onPrimary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: onPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        side: const BorderSide(color: primaryColor, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: outlineVariantColor, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: errorColor, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: errorColor, width: 2),
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF6B6B6B),
        fontSize: 16,
      ),
      hintStyle: const TextStyle(
        color: Color(0xFF9E9E9E),
        fontSize: 16,
      ),
      errorStyle: const TextStyle(
        color: errorColor,
        fontSize: 12,
      ),
      prefixIconColor: const Color(0xFF9E9E9E),
      suffixIconColor: const Color(0xFF9E9E9E),
    ),
    cardTheme: CardThemeData(
      color: surfaceColor,
      elevation: 1,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surfaceColor,
      selectedItemColor: primaryColor,
      unselectedItemColor: Color(0xFF9E9E9E),
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: surfaceColor,
      indicatorColor: primaryColor.withOpacity(0.1),
      labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
        (states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: primaryColor,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xFF9E9E9E),
          );
        },
      ),
      iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
        (states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primaryColor, size: 24);
          }
          return const IconThemeData(color: Color(0xFF9E9E9E), size: 24);
        },
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: primaryColor.withOpacity(0.1),
      selectedColor: primaryColor,
      labelStyle: const TextStyle(color: primaryColor, fontWeight: FontWeight.w500),
      secondaryLabelStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: const BorderSide(color: Colors.transparent),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: surfaceColor,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      titleTextStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      contentTextStyle: const TextStyle(
        fontSize: 16,
        color: onSurface,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: const Color(0xFF1C1B1F),
      contentTextStyle: const TextStyle(color: Colors.white, fontSize: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      behavior: SnackBarBehavior.floating,
      actionTextColor: secondaryColor,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      foregroundColor: onPrimary,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primaryColor,
      linearTrackColor: Color(0xFFE0E0E0),
      circularTrackColor: Color(0xFFE0E0E0),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 57, fontWeight: FontWeight.w400, color: onBackground),
      displayMedium: TextStyle(fontSize: 45, fontWeight: FontWeight.w400, color: onBackground),
      displaySmall: TextStyle(fontSize: 36, fontWeight: FontWeight.w400, color: onBackground),
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w600, color: onBackground),
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: onBackground),
      headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: onBackground),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: onBackground),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: onBackground),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: onBackground),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: onBackground),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: onBackground),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: onBackground),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: onBackground),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: onBackground),
      labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: onBackground),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF76E8F4),
      onPrimary: Color(0xFF002124),
      primaryContainer: Color(0xFF004D52),
      onPrimaryContainer: Color(0xFFD6F6F4),
      secondary: Color(0xFF52B69A),
      onSecondary: Color(0xFF000000),
      secondaryContainer: Color(0xFF003D3F),
      onSecondaryContainer: Color(0xFFA6F3D8),
      tertiary: Color(0xFF52B69A),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFF003B2D),
      onTertiaryContainer: Color(0xFFA6F3D8),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),
      background: Color(0xFF1C1B1F),
      onBackground: Color(0xFFE6E1E5),
      surface: Color(0xFF1C1B1F),
      onSurface: Color(0xFFE6E1E5),
      surfaceVariant: Color(0xFF3F494A),
      onSurfaceVariant: Color(0xFFC4CDD0),
      outline: Color(0xFF8E9699),
      outlineVariant: Color(0xFF3F494A),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFE6E1E5),
      onInverseSurface: Color(0xFF1C1B1F),
      inversePrimary: Color(0xFF006D77),
    ),
    scaffoldBackgroundColor: const Color(0xFF1C1B1F),
    cardColor: const Color(0xFF242424),
    dividerColor: const Color(0xFF3F494A),
  );
}