import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import '../theme/neu_shadow_painter.dart';

/// Neumorphic linear progress bar with inset track and raised fill.
class NeuProgressBar extends StatelessWidget {
  const NeuProgressBar({
    super.key,
    required this.value,
    this.height = 10,
  });

  final double value; // 0.0 – 1.0
  final double height;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fillWidth = value.clamp(0.0, 1.0) * constraints.maxWidth;
        return CustomPaint(
          painter: InsetRRectPainter(borderRadius: height / 2, depth: 3),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(height / 2),
              color: NeuColors.surface,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                width: fillWidth,
                height: height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(height / 2),
                  color: NeuColors.accent,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
