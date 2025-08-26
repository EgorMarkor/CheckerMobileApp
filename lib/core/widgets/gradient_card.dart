import 'package:flutter/material.dart';
import '../../app/theme.dart';

/// Универсальная «тёмная» карточка с вертикальным градиентом и тонкой рамкой,
/// как в вашем HTML (.bg_black + border_card).
class GradientCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final GestureTapCallback? onTap;

  /// Позволяет переопределить градиент и цвет рамки при необходимости.
  final Gradient? gradient;
  final Color? borderColor;

  const GradientCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.borderRadius = 20,
    this.onTap,
    this.gradient,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        gradient: gradient ?? blackGradient,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: (borderColor ?? const Color(0xFFB3D6FF)).withOpacity(0.03),
          width: 1,
        ),
      ),
      child: child,
    );

    if (onTap == null) return card;

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius),
        onTap: onTap,
        child: card,
      ),
    );
  }
}
