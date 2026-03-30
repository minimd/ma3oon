import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/neu_colors.dart';
import '../theme/neu_shadow_painter.dart';

/// Neumorphic toggle switch with animated knob.
class NeuToggle extends StatefulWidget {
  const NeuToggle({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  State<NeuToggle> createState() => _NeuToggleState();
}

class _NeuToggleState extends State<NeuToggle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    if (widget.value) _controller.value = 1.0;
  }

  @override
  void didUpdateWidget(NeuToggle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      widget.value ? _controller.forward() : _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    HapticFeedback.lightImpact();
    widget.onChanged(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    const trackWidth = 56.0;
    const trackHeight = 30.0;
    const knobSize = 26.0;
    const trackRadius = trackHeight / 2;

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final t = _animation.value;
          final knobX = 2 + t * (trackWidth - knobSize - 4);
          final trackColor = Color.lerp(
            NeuColors.surface,
            NeuColors.accent,
            t,
          )!;

          return CustomPaint(
            painter: InsetRRectPainter(
              borderRadius: trackRadius,
              depth: 3,
            ),
            child: Container(
              width: trackWidth,
              height: trackHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(trackRadius),
                color: trackColor,
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: knobX,
                    top: 2,
                    child: CustomPaint(
                      painter: const LongShadowCirclePainter(
                        shadowLength: 6,
                        shadowOpacity: 0.1,
                        highlightBlur: 4,
                        highlightOffset: Offset(-1.5, -1.5),
                      ),
                      child: Container(
                        width: knobSize,
                        height: knobSize,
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
      ),
    );
  }
}
