import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/neu_colors.dart';
import '../theme/neu_shadow_painter.dart';

/// Circular neumorphic icon button with press animation and haptic feedback.
class NeuIconButton extends StatefulWidget {
  const NeuIconButton({
    super.key,
    required this.icon,
    this.size = 56,
    this.onTap,
  });

  final IconData icon;
  final double size;
  final VoidCallback? onTap;

  @override
  State<NeuIconButton> createState() => _NeuIconButtonState();
}

class _NeuIconButtonState extends State<NeuIconButton>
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
    widget.onTap?.call();
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final t = _animation.value;
            final shadowLen = (NeuColors.shadowLength * (1 - t)).round();
            final hlBlur = NeuColors.highlightBlur * (1 - t);
            final hlOffset = NeuColors.highlightOffset * (1 - t);

            return CustomPaint(
              painter: LongShadowCirclePainter(
                shadowLength: shadowLen,
                highlightBlur: hlBlur,
                highlightOffset: hlOffset,
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.lerp(NeuColors.raised, NeuColors.surface, t),
                ),
                child: Center(
                  child: Icon(widget.icon, size: 28, color: NeuColors.icon),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Pill-shaped neumorphic text button with press animation and haptic feedback.
class NeuPillButton extends StatefulWidget {
  const NeuPillButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.enabled = true,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  State<NeuPillButton> createState() => _NeuPillButtonState();
}

class _NeuPillButtonState extends State<NeuPillButton>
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
    if (!widget.enabled) return;
    HapticFeedback.heavyImpact();
    _controller.forward();
  }

  void _onTapUp(TapUpDetails _) {
    if (!widget.enabled) return;
    HapticFeedback.lightImpact();
    _controller.reverse();
    widget.onTap?.call();
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    final opacity = widget.enabled ? 1.0 : 0.4;

    return Opacity(
      opacity: opacity,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final t = _animation.value;
            final shadowLen = (16 * (1 - t)).round();
            final hlBlur = NeuColors.highlightBlur * (1 - t);
            final hlOffset = NeuColors.highlightOffset * (1 - t);

            return CustomPaint(
              painter: LongShadowRRectPainter(
                borderRadius: 28,
                shadowLength: shadowLen,
                highlightBlur: hlBlur,
                highlightOffset: hlOffset,
              ),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  color: Color.lerp(NeuColors.raised, NeuColors.surface, t),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(widget.icon, size: 20, color: NeuColors.icon),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      widget.label,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: NeuColors.icon,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
