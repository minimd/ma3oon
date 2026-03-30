import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import '../theme/neu_shadow_painter.dart';

/// Neumorphic inset text field — looks pressed into the surface.
class NeuTextField extends StatelessWidget {
  const NeuTextField({
    super.key,
    this.hint,
    this.icon,
    this.controller,
    this.obscureText = false,
  });

  final String? hint;
  final IconData? icon;
  final TextEditingController? controller;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const InsetRRectPainter(borderRadius: 16, depth: 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: NeuColors.surface,
        ),
        child: TextField(
          controller: controller,
          obscureText: obscureText,
          style: const TextStyle(color: NeuColors.icon, fontSize: 15),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: TextStyle(
              color: NeuColors.icon.withValues(alpha: 0.4),
              fontSize: 15,
            ),
            icon: icon != null
                ? Icon(icon, color: NeuColors.icon.withValues(alpha: 0.5), size: 22)
                : null,
          ),
        ),
      ),
    );
  }
}
