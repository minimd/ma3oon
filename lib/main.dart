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
      home: const Scaffold(
        backgroundColor: Color(0xFFE8E8E8),
        body: IconButtonGrid(),
      ),
    );
  }
}

class IconButtonGrid extends StatefulWidget {
  const IconButtonGrid({super.key});

  @override
  State<IconButtonGrid> createState() => _IconButtonGridState();
}

class _IconButtonGridState extends State<IconButtonGrid> {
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

  double _lightCol = 2;
  double _lightRow = 2;
  double _minShadow = 0;
  double _maxShadow = 36;

  @override
  Widget build(BuildContext context) {
    final maxDist = math.sqrt(
      math.pow(3 - _lightCol, 2) + math.pow(3 - _lightRow, 2),
    );

    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                  ),
                  itemCount: _icons.length,
                  itemBuilder: (context, index) {
                    final row = index ~/ 4;
                    final col = index % 4;

                    final dx = col - _lightCol;
                    final dy = row - _lightRow;
                    final dist = math.sqrt(dx * dx + dy * dy);
                    final angle = math.atan2(dy, dx);

                    final normalizedDist =
                        maxDist > 0 ? dist / maxDist : 0.0;
                    final shadowLength = (_minShadow +
                            (_maxShadow - _minShadow) * normalizedDist)
                        .round();

                    final highlightOffset = Offset(
                      -math.cos(angle) * 3,
                      -math.sin(angle) * 3,
                    );

                    return _CircleIconButton(
                      icon: _icons[index],
                      shadowLength: shadowLength,
                      shadowAngle: angle,
                      highlightOffset: highlightOffset,
                    );
                  },
                ),
              ),
            ),
          ),
          _buildSliders(),
        ],
      ),
    );
  }

  Widget _buildSliders() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            offset: const Offset(0, -2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SliderRow(
            label: 'Light X',
            value: _lightCol,
            min: -10,
            max: 10,
            onChanged: (v) => setState(() => _lightCol = v),
          ),
          _SliderRow(
            label: 'Light Y',
            value: _lightRow,
            min: -10,
            max: 10,
            onChanged: (v) => setState(() => _lightRow = v),
          ),
          _SliderRow(
            label: 'Min Shadow',
            value: _minShadow,
            min: 0,
            max: 20,
            onChanged: (v) => setState(() => _minShadow = v),
          ),
          _SliderRow(
            label: 'Max Shadow',
            value: _maxShadow,
            min: 20,
            max: 50,
            onChanged: (v) => setState(() => _maxShadow = v),
          ),
        ],
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF5A6070),
            ),
          ),
        ),
        Expanded(
          child: SliderTheme(
            data: SliderThemeData(
              activeTrackColor: const Color(0xFF5A6070),
              inactiveTrackColor: const Color(0xFFCCCCCC),
              thumbColor: const Color(0xFFF0F0F0),
              overlayColor: const Color(0xFF5A6070).withValues(alpha: 0.1),
              trackHeight: 3,
              thumbShape:
                  const RoundSliderThumbShape(enabledThumbRadius: 7),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ),
        SizedBox(
          width: 40,
          child: Text(
            value.round().toString(),
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF5A6070),
            ),
          ),
        ),
      ],
    );
  }
}

class _CircleIconButton extends StatefulWidget {
  const _CircleIconButton({
    required this.icon,
    required this.shadowLength,
    required this.shadowAngle,
    required this.highlightOffset,
  });

  final IconData icon;
  final int shadowLength;
  final double shadowAngle;
  final Offset highlightOffset;

  @override
  State<_CircleIconButton> createState() => _CircleIconButtonState();
}

class _CircleIconButtonState extends State<_CircleIconButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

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
          final currentShadowLength =
              (widget.shadowLength * (1 - t)).round();
          final currentHighlightBlur = 8.0 * (1 - t);
          final currentHighlightOffset = widget.highlightOffset * (1 - t);

          return CustomPaint(
            painter: LongShadowCirclePainter(
              shadowLength: currentShadowLength,
              shadowAngle: widget.shadowAngle,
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
      canvas.drawCircle(
        center + Offset(dx * i, dy * i),
        radius,
        paint,
      );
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
