import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/neu_colors.dart';
import '../theme/neu_shadow_painter.dart';

/// Neumorphic slider with inset track and raised thumb.
class NeuSlider extends StatefulWidget {
  const NeuSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final double value; // 0.0 – 1.0
  final ValueChanged<double> onChanged;

  @override
  State<NeuSlider> createState() => _NeuSliderState();
}

class _NeuSliderState extends State<NeuSlider> {
  static const _trackHeight = 10.0;
  static const _thumbSize = 28.0;

  void _onPanUpdate(DragUpdateDetails details, double trackWidth) {
    final box = context.findRenderObject() as RenderBox;
    final dx = box.globalToLocal(details.globalPosition).dx;
    final clamped = (dx / trackWidth).clamp(0.0, 1.0);
    widget.onChanged(clamped);
  }

  void _onPanEnd(DragEndDetails _) {
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final trackWidth = constraints.maxWidth;
        final thumbX = widget.value * (trackWidth - _thumbSize);

        return GestureDetector(
          onPanUpdate: (d) => _onPanUpdate(d, trackWidth),
          onPanEnd: _onPanEnd,
          child: SizedBox(
            height: _thumbSize + 8,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Track background (inset)
                Positioned.fill(
                  top: (_thumbSize + 8 - _trackHeight) / 2,
                  bottom: (_thumbSize + 8 - _trackHeight) / 2,
                  child: CustomPaint(
                    painter: const InsetRRectPainter(
                      borderRadius: 5,
                      depth: 3,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: NeuColors.surface,
                      ),
                    ),
                  ),
                ),
                // Active fill
                Positioned(
                  left: 0,
                  top: (_thumbSize + 8 - _trackHeight) / 2,
                  bottom: (_thumbSize + 8 - _trackHeight) / 2,
                  width: thumbX + _thumbSize / 2,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: NeuColors.accent.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                // Thumb
                Positioned(
                  left: thumbX,
                  top: 4,
                  child: CustomPaint(
                    painter: const LongShadowCirclePainter(
                      shadowLength: 8,
                      shadowOpacity: 0.1,
                      highlightBlur: 4,
                      highlightOffset: Offset(-2, -2),
                    ),
                    child: Container(
                      width: _thumbSize,
                      height: _thumbSize,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: NeuColors.raised,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
