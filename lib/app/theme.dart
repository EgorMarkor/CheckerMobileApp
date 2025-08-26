import 'package:flutter/material.dart';

class AppPalette {
  static const bg = Color(0xFF0C0F16); // #0c0f16
  static const blackCardTop = Color(0xFF171C24);
  static const blackCardBottom = Color(0xFF11151A);
  static const textMuted = Color(0xFF464F5D);
  static const greenLight = Color(0xFF13CD90);
  static const greenStart = Color(0xFF0CC88B);
  static const greenEnd = Color(0xFF1D785B);
}

LinearGradient get blackGradient => const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [AppPalette.blackCardTop, AppPalette.blackCardBottom],
    );

LinearGradient get greenGradient => const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppPalette.greenStart, AppPalette.greenEnd],
    );

ThemeData buildTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppPalette.bg,
    fontFamily: 'Sans', // подключён в pubspec.yaml как семейство Sans
    splashFactory: InkRipple.splashFactory,
  );

  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: AppPalette.greenLight,
      secondary: AppPalette.greenEnd,
      surface: AppPalette.blackCardBottom,
    ),
    textTheme: base.textTheme.apply(
      bodyColor: const Color(0xFFD8D8DF),
      displayColor: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppPalette.bg,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF0C0F14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      hintStyle: const TextStyle(color: Colors.white54),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: AppPalette.greenLight,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
    ),
    cardTheme: CardTheme(
      color: AppPalette.blackCardBottom.withOpacity(0.85),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: const Color(0xFFB3D6FF).withOpacity(0.03),
          width: 1,
        ),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
    ),
  );
}
