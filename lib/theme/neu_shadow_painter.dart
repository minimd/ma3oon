import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'neu_colors.dart';

/// Paints a long shadow + highlight glow behind a circle.
class LongShadowCirclePainter extends CustomPainter {
  const LongShadowCirclePainter({
    this.shadowLength = NeuColors.shadowLength,
    this.shadowAngle = NeuColors.shadowAngle,
    this.shadowOpacity = NeuColors.shadowOpacity,
    this.highlightOffset = NeuColors.highlightOffset,
    this.highlightBlur = NeuColors.highlightBlur,
    this.highlightColor = NeuColors.highlightColor,
  });

  final int shadowLength;
  final double shadowAngle;
  final double shadowOpacity;
  final Offset highlightOffset;
  final double highlightBlur;
  final Color highlightColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final dx = math.cos(shadowAngle);
    final dy = math.sin(shadowAngle);

    for (int i = shadowLength; i > 0; i--) {
      final t = 1 - i / shadowLength;
      final paint = Paint()
        ..color = Colors.black.withValues(alpha: shadowOpacity * t);
      canvas.drawCircle(center + Offset(dx * i, dy * i), radius, paint);
    }

    if (highlightBlur > 0) {
      final highlightPaint = Paint()
        ..color = highlightColor
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, highlightBlur);
      canvas.drawCircle(center + highlightOffset, radius, highlightPaint);
    }
  }

  @override
  bool shouldRepaint(covariant LongShadowCirclePainter oldDelegate) =>
      shadowLength != oldDelegate.shadowLength ||
      shadowAngle != oldDelegate.shadowAngle ||
      shadowOpacity != oldDelegate.shadowOpacity ||
      highlightOffset != oldDelegate.highlightOffset ||
      highlightBlur != oldDelegate.highlightBlur ||
      highlightColor != oldDelegate.highlightColor;
}

/// Paints a long shadow + highlight glow behind a rounded rectangle.
class LongShadowRRectPainter extends CustomPainter {
  const LongShadowRRectPainter({
    this.borderRadius = 16,
    this.shadowLength = NeuColors.shadowLength,
    this.shadowAngle = NeuColors.shadowAngle,
    this.shadowOpacity = NeuColors.shadowOpacity,
    this.highlightOffset = NeuColors.highlightOffset,
    this.highlightBlur = NeuColors.highlightBlur,
    this.highlightColor = NeuColors.highlightColor,
  });

  final double borderRadius;
  final int shadowLength;
  final double shadowAngle;
  final double shadowOpacity;
  final Offset highlightOffset;
  final double highlightBlur;
  final Color highlightColor;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    final dx = math.cos(shadowAngle);
    final dy = math.sin(shadowAngle);

    for (int i = shadowLength; i > 0; i--) {
      final t = 1 - i / shadowLength;
      final paint = Paint()
        ..color = Colors.black.withValues(alpha: shadowOpacity * t);
      canvas.drawRRect(rrect.shift(Offset(dx * i, dy * i)), paint);
    }

    if (highlightBlur > 0) {
      final highlightPaint = Paint()
        ..color = highlightColor
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, highlightBlur);
      canvas.drawRRect(rrect.shift(highlightOffset), highlightPaint);
    }
  }

  @override
  bool shouldRepaint(covariant LongShadowRRectPainter oldDelegate) =>
      borderRadius != oldDelegate.borderRadius ||
      shadowLength != oldDelegate.shadowLength ||
      shadowAngle != oldDelegate.shadowAngle ||
      shadowOpacity != oldDelegate.shadowOpacity ||
      highlightOffset != oldDelegate.highlightOffset ||
      highlightBlur != oldDelegate.highlightBlur ||
      highlightColor != oldDelegate.highlightColor;
}

/// Paints an inset (concave) rounded rectangle — shadow on top-left, highlight on bottom-right.
class InsetRRectPainter extends CustomPainter {
  const InsetRRectPainter({
    this.borderRadius = 16,
    this.depth = 4,
  });

  final double borderRadius;
  final double depth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    // Dark shadow top-left (inner)
    final darkPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.12)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, depth);
    canvas.drawRRect(rrect.shift(Offset(-depth / 2, -depth / 2)), darkPaint);

    // Light highlight bottom-right (inner)
    final lightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.7)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, depth);
    canvas.drawRRect(rrect.shift(Offset(depth / 2, depth / 2)), lightPaint);

    // Fill to cover the center
    final fillPaint = Paint()..color = NeuColors.surface.withValues(alpha: 0.5);
    canvas.drawRRect(rrect, fillPaint);
  }

  @override
  bool shouldRepaint(covariant InsetRRectPainter oldDelegate) =>
      borderRadius != oldDelegate.borderRadius || depth != oldDelegate.depth;
}
