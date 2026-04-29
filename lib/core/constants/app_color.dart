import 'package:flutter/material.dart';

class AppColor {
  // Common colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color gray = Color(0xFFCCCCCC);
  static const Color black = Color(0xFF3B3B3B);
  static const Color green = Color(0xFF9DFFB5);

  // Boy color palette
  static const Color primaryColorB = Color(0xFF7DD3FC);
  static const Color secondaryColorB = Color(0xFF0891B2);
  static const Color backgroundColorB = Color(0xFFE0F2FE);

  // Girl color palette
  static const Color primaryColorG = Color(0xFFFBCFE8);
  static const Color secondaryColorG = Color(0xFFF43F5E);
  static const Color backgroundColorG = Color(0xFFFCE7F3);

  static ThemeData get boyMode => _buildTheme(
    primary: primaryColorB,
    secondary: secondaryColorB,
    background: backgroundColorB,
  );

  static ThemeData get girlMode => _buildTheme(
    primary: primaryColorG,
    secondary: secondaryColorG,
    background: backgroundColorG,
  );

  static ThemeData _buildTheme({
    required Color primary,
    required Color secondary,
    required Color background,
  }) {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: secondary,
      surface: white,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: primary,
        foregroundColor: black,
        elevation: 0,
      ),
      cardColor: white,
      dividerColor: gray,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: black),
        bodyMedium: TextStyle(color: black),
        bodySmall: TextStyle(color: black),
      ),
    );
  }
}
