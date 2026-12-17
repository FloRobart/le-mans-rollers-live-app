import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// Themes of the application, inspired by the timing monitors of a paddock.
class AppTheme {
  AppTheme._();

  /// Yellow of the 24 Heures Rollers.
  static const Color brandYellow = Color(0xFFFFE600);

  static const double cornerRadius = 14;

  /// Widest content readable on a large screen: beyond it the content is centered.
  static const double maximumContentWidth = 960;

  /// Digits of the same width: a running timer does not shake, and columns of times line up.
  static const List<FontFeature> tabularFigures = [
    FontFeature.tabularFigures(),
  ];

  /// Light theme: dark ink on white, the yellow only fills surfaces because it is unreadable as text.
  static ThemeData light() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: brandYellow,
          brightness: Brightness.light,
        ).copyWith(
          primary: const Color(0xFF111827),
          onPrimary: Colors.white,
          primaryContainer: brandYellow,
          onPrimaryContainer: const Color(0xFF1F1B00),
          secondary: const Color(0xFF0E7490),
          surface: const Color(0xFFF5F6F8),
          onSurface: const Color(0xFF111827),
          onSurfaceVariant: const Color(0xFF5B6472),
          surfaceContainerLowest: Colors.white,
          surfaceContainerLow: Colors.white,
          surfaceContainer: const Color(0xFFEEF0F3),
          surfaceContainerHigh: const Color(0xFFE6E9ED),
          surfaceContainerHighest: const Color(0xFFDDE1E6),
          outlineVariant: const Color(0xFFDDE1E6),
        );

    return _build(colorScheme, LiveColors.light);
  }

  /// Dark theme: the yellow becomes the accent, on surfaces dark enough to be used at night.
  static ThemeData dark() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: brandYellow,
          brightness: Brightness.dark,
        ).copyWith(
          primary: brandYellow,
          onPrimary: const Color(0xFF1F1B00),
          primaryContainer: const Color(0xFF3A3400),
          onPrimaryContainer: brandYellow,
          secondary: const Color(0xFF67D4EC),
          surface: const Color(0xFF0F1115),
          onSurface: const Color(0xFFF1F3F5),
          onSurfaceVariant: const Color(0xFF9BA3AF),
          surfaceContainerLowest: const Color(0xFF0B0D10),
          surfaceContainerLow: const Color(0xFF171A20),
          surfaceContainer: const Color(0xFF1C2027),
          surfaceContainerHigh: const Color(0xFF242932),
          surfaceContainerHighest: const Color(0xFF2D333D),
          outlineVariant: const Color(0xFF2D333D),
        );

    return _build(colorScheme, LiveColors.dark);
  }

  static ThemeData _build(ColorScheme colorScheme, LiveColors liveColors) {
    final roundedShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(cornerRadius),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: [liveColors],

      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: roundedShape.copyWith(
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
          minimumSize: const Size(0, 48),
          shape: roundedShape,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape: roundedShape,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        indicatorColor: colorScheme.primaryContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
      ),

      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        indicatorColor: colorScheme.primaryContainer,
      ),

      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: colorScheme.primaryContainer,
          selectedForegroundColor: colorScheme.onPrimaryContainer,
        ),
      ),

      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: roundedShape,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
    );
  }
}
