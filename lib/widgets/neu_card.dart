import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import '../theme/neu_shadow_painter.dart';

/// Neumorphic card.
///
/// [flat] — set true for non-interactive containers. Keeps the raised
/// background color but strips the shadow/highlight so it sits quietly
/// on the surface without implying it can be pressed.
class NeuCard extends StatelessWidget {
  const NeuCard({
    super.key,
    required this.child,
    this.borderRadius = 20,
    this.padding = const EdgeInsets.all(20),
    this.shadowLength = 16,
    this.flat = false,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsets padding;
  final int shadowLength;
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final container = Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: NeuColors.raised,
      ),
      child: child,
    );

    if (flat) return container;

    return CustomPaint(
      painter: LongShadowRRectPainter(
        borderRadius: borderRadius,
        shadowLength: shadowLength,
      ),
      child: container,
    );
  }
}
