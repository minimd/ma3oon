import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFE8E8E8),
        body: const Center(
          child: IconButtonGrid(),
        ),
      ),
    );
  }
}

class IconButtonGrid extends StatelessWidget {
  const IconButtonGrid({super.key});

  static const List<IconData> _icons = [
    Icons.group_outlined,
    Icons.chat_bubble_outline,
    Icons.settings_outlined,
    Icons.attach_money,
    Icons.monitor_outlined,
    Icons.phone_android_outlined,
    Icons.language_outlined,
    Icons.storage_outlined,
    Icons.home_outlined,
    Icons.find_in_page_outlined,
    Icons.phone_in_talk_outlined,
    Icons.verified_outlined,
    Icons.search_outlined,
    Icons.local_shipping_outlined,
    Icons.work_outline,
    Icons.lock_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
        ),
        itemCount: _icons.length,
        itemBuilder: (context, index) {
          return _CircleIconButton(icon: _icons[index]);
        },
      ),
    );
  }
}

class _CircleIconButton extends StatefulWidget {
  const _CircleIconButton({required this.icon});

  final IconData icon;

  @override
  State<_CircleIconButton> createState() => _CircleIconButtonState();
}

class _CircleIconButtonState extends State<_CircleIconButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  static const _shadowLength = 24;


  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
      reverseCurve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) {
    HapticFeedback.heavyImpact();
    _controller.forward();
  }

  void _onTapUp(TapUpDetails _) {
    HapticFeedback.lightImpact();
    _controller.reverse();
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final t = _animation.value;
          final currentShadowLength = (_shadowLength * (1 - t)).round();
          final currentHighlightBlur = 8.0 * (1 - t);
          final currentHighlightOffset = Offset(-3 * (1 - t), -3 * (1 - t));

          return CustomPaint(
            painter: LongShadowCirclePainter(
              shadowLength: currentShadowLength,
              highlightBlur: currentHighlightBlur,
              highlightOffset: currentHighlightOffset,
            ),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.lerp(
                  const Color(0xFFF0F0F0),
                  const Color(0xFFE8E8E8),
                  t,
                ),
              ),
              child: Center(
                child: Icon(
                  widget.icon,
                  size: 28,
                  color: const Color(0xFF5A6070),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class LongShadowCirclePainter extends CustomPainter {
  const LongShadowCirclePainter({
    this.shadowLength = 24,
    this.shadowAngle = 0.785,
    this.shadowOpacity = 0.07,
    this.highlightOffset = const Offset(-3, -3),
    this.highlightBlur = 8,
    this.highlightColor = Colors.white,
  });

  /// How far the long shadow extends (in logical pixels).
  final int shadowLength;

  /// Direction of the shadow in radians (0 = right, π/4 ≈ 0.785 = bottom-right).
  final double shadowAngle;

  /// Peak opacity of the shadow at its nearest point.
  final double shadowOpacity;

  /// Offset for the white highlight glow (top-left looks best).
  final Offset highlightOffset;

  /// Blur radius for the white highlight.
  final double highlightBlur;

  /// Color of the highlight glow.
  final Color highlightColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final dx = math.cos(shadowAngle);
    final dy = math.sin(shadowAngle);

    // Long shadow — stacked circles, fading out
    for (int i = shadowLength; i > 0; i--) {
      final t = 1 - i / shadowLength;
      final paint = Paint()
        ..color = Colors.black.withValues(alpha: shadowOpacity * t);
      canvas.drawCircle(
        center + Offset(dx * i, dy * i),
        radius,
        paint,
      );
    }

    // White highlight glow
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
