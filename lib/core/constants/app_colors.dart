import 'package:flutter/material.dart';

/// Единая палитра приложения.
/// Значения синхронизированы с вашими HTML-стилями (bg_black, тексты, зелёные CTA).
class AppColors {
  // Базовый фон страницы: #0C0F16
  static const Color bg = Color(0xFF0C0F16);

  // Тёмные карточки (градиент сверху-вниз)
  static const Color cardTop = Color(0xFF171C24);   // from
  static const Color cardBottom = Color(0xFF11151A); // to

  // Тексты
  static const Color textPrimary = Color(0xFFD8D8DF);
  static const Color textMuted = Color(0xFF464F5D);
  static const Color textWhite = Colors.white;

  // Зелёные акценты/CTA
  static const Color greenLight = Color(0xFF13CD90); // прогресс/подсветки
  static const Color greenStart = Color(0xFF0CC88B); // градиент CTA (start)
  static const Color greenEnd = Color(0xFF1D785B);   // градиент CTA (end)

  // Успех/ошибка (бейджи)
  static const Color success = Color(0xFF13CD90);
  static const Color successBg = Color(0x4213CD90); // 0x42 ≈ 26% opacity
  static const Color error = Color(0xFFFF3D41);
  static const Color errorBg = Color(0x42FF3D41);

  // Обводка «стеклянных» карточек
  static const Color glassBorder = Color(0xFFB3D6FF); // используем с низкой прозрачностью

  // Поля ввода/капсулы
  static const Color inputBg = Color(0xFF0C0F14);

  // Прочие
  static const Color iconInactive = Color(0xFFB0B6C0);
}
