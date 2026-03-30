import 'package:flutter/material.dart';

abstract final class NeuColors {
  static const surface = Color(0xFFE8E8E8);
  static const raised = Color(0xFFF0F0F0);
  static const icon = Color(0xFF5A6070);
  static const accent = Color(0xFF4A7CC7);

  static const shadowOpacity = 0.07;
  static const shadowAngle = 0.785; // 45° in radians
  static const shadowLength = 24;

  static const highlightColor = Colors.white;
  static const highlightBlur = 8.0;
  static const highlightOffset = Offset(-3, -3);
}
