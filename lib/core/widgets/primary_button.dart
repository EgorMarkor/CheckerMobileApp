import 'package:flutter/material.dart';
import '../../app/theme.dart';

/// Основная градиентная кнопка в стиле зелёных CTA из макета.
/// Использует greenGradient и скругления 16–20.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Widget? leading; // иконка слева
  final double height;
  final double radius;
  final EdgeInsetsGeometry padding;
  final TextStyle? textStyle;
  final bool enabled;
  final bool fullWidth;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.leading,
    this.height = 56,
    this.radius = 16,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.textStyle,
    this.enabled = true,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    final child = _buildContent(context);
    return Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: enabled ? onPressed : null,
        child: Ink(
          height: height,
          width: fullWidth ? double.infinity : null,
          padding: padding,
          decoration: BoxDecoration(
            gradient: greenGradient,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final style = textStyle ??
        const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );
  }
}
