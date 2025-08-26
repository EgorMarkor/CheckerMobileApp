import 'package:flutter/material.dart';
import '../../app/theme.dart';

/// Линейный прогресс-бар для шагов мастера проверки.
/// Аналог вашего progress-container / progress-bar из HTML.
/// 
/// Пример:
/// ```dart
/// StepProgressBar(value: 0.6) // 60%
/// ```
class StepProgressBar extends StatelessWidget {
  /// Значение прогресса от 0.0 до 1.0
  final double value;

  /// Высота полосы
  final double height;

  /// Радиус скругления контейнера
  final double borderRadius;

  /// Цвет/градиент фона (подложка)
  final Color backgroundColor;

  const StepProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.borderRadius = 30,
    this.backgroundColor = const Color(0xFF171C23),
  });

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      clipBehavior: Clip.antiAlias,
      child: Align(
        alignment: Alignment.centerLeft,
        child: AnimatedFractionallySizedBox(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          widthFactor: clamped,
          child: Container(
            decoration: BoxDecoration(
              gradient: greenGradient,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        ),
      ),
    );
  }
}
