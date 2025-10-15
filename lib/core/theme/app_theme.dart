
import 'package:flutter/material.dart';
import 'button_styles.dart';
import 'text_styles.dart';

/// Main theme configuration for the application.
class AppTheme {
  // Private constant for the primary color to ensure consistency.
  static const Color _primaryColor = Color(0xFFB32C22);

  /// The main theme data for the app.
  static ThemeData get theme {
    return ThemeData(
      // Enable Material Design 3.
      useMaterial3: true,

      // Define the color scheme from a seed color.
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        primary: _primaryColor,
      ),

      // Apply custom text themes.
      // We map our custom styles to Material Design's text theme roles.
      textTheme: const TextTheme(
        // Example of mapping: Use displayLarge for the main counter number.
        displayLarge: AppTextStyles.counterNumber,
        // Example of mapping: Use bodyMedium for the label.
        bodyMedium: AppTextStyles.counterLabel,
      ),

      // Apply custom button themes.
      floatingActionButtonTheme: AppButtonStyles.floatingActionButtonTheme,
      iconButtonTheme: AppButtonStyles.iconButtonTheme,
    );
  }
}
