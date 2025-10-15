
import 'package:flutter/material.dart';

/// A class to hold custom button styles and themes for the app.
class AppButtonStyles {
  // Private constant for the primary color to ensure consistency.
  static const Color _primaryColor = Color(0xFFB32C22);

  /// Theme for FloatingActionButtons.
  static const FloatingActionButtonThemeData floatingActionButtonTheme = 
      FloatingActionButtonThemeData(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        shape: CircleBorder(),
      );

  /// Theme for IconButtons.
  static final IconButtonThemeData iconButtonTheme = IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: _primaryColor,
          highlightColor: _primaryColor.withAlpha((255 * 0.1).round()),
        ),
      );
}
