import 'package:flutter/material.dart';

/// Shared color palette and text styles for the NovaFlix UI.
class NFColors {
  static const background = Color(0xFF141414);
  static const surface = Color(0xFF1F1F1F);
  static const surfaceLight = Color(0xFF2A2A2A);
  static const red = Color(0xFFE50914);
  static const grey = Color(0xFFB3B3B3);
  static const greyDark = Color(0xFF808080);
  static const fieldBorder = Color(0xFF3A3A3A);
}

class NFTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: NFColors.background,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.fromSeed(
        seedColor: NFColors.red,
        brightness: Brightness.dark,
        surface: NFColors.background,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NFColors.surface,
        hintStyle: const TextStyle(color: NFColors.greyDark),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: NFColors.fieldBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: NFColors.fieldBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: NFColors.red),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: NFColors.red,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: NFColors.fieldBorder),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Colors.white),
      ),
    );
  }
}

/// The NOVAFLIX wordmark logo, used across screens.
class NFLogo extends StatelessWidget {
  final double fontSize;
  const NFLogo({super.key, this.fontSize = 24});

  @override
  Widget build(BuildContext context) {
    return Text(
      'NOVAFLIX',
      style: TextStyle(
        color: NFColors.red,
        fontWeight: FontWeight.w900,
        fontSize: fontSize,
        letterSpacing: 1.5,
      ),
    );
  }
}
