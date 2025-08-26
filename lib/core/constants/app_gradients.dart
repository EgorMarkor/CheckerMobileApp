import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Сборник градиентов, совпадающих со стилями из HTML:
/// - .bg_black (тёмная карточка)
/// - .green_button / зелёные CTA
/// - .bg_you (синяя кнопка «Перейти в ЮКасса»)
/// - .bg_success (зелёная кнопка «Вернуться к услугам»)
class AppGradients {
  /// Тёмная карточка (аналог .bg_black):
  /// linear-gradient(180deg, #171C24 0%, #11151A 100%)
  static const Gradient blackVertical = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.cardTop,
      AppColors.cardBottom,
    ],
  );

  /// Основной зелёный CTA (аналог .green_button):
  /// linear-gradient(247.01deg, #0CC88B 19.49%, #1D785B 97.92%)
  static const Gradient greenCTA = LinearGradient(
    begin: Alignment(-0.7, -0.7),
    end: Alignment(0.9, 0.9),
    colors: [
      AppColors.greenStart,
      AppColors.greenEnd,
    ],
  );

  /// Синяя кнопка оплаты «Перейти в Ю-касса» (аналог .bg_you):
  /// linear-gradient(90deg, #1570D8 0%, #268BFF 100%)
  static const Gradient youBlue = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF1570D8),
      Color(0xFF268BFF),
    ],
  );

  /// Зелёная кнопка успеха (аналог .bg_success):
  /// linear-gradient(247deg, #0CC88B 19.49%, #1D785B 97.92%)
  static const Gradient successGreen = LinearGradient(
    begin: Alignment(-0.7, -0.7),
    end: Alignment(0.9, 0.9),
    colors: [
      AppColors.greenStart,
      AppColors.greenEnd,
    ],
  );
}
