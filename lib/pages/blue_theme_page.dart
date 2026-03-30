import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/neu_shadow_painter.dart';

// ─── Blue palette ─────────────────────────────────────────────────────────────
// Everything on this page uses these instead of NeuColors so the tint is
// self-contained and doesn't bleed into the other pages.

abstract final class _Blue {
  static const surface = Color(0xFFDEE8F2); // blue-gray base
  static const raised = Color(0xFFE8F0F8); // slightly lighter
  static const icon = Color(0xFF3D5A80); // deep blue-gray text/icons
  static const accent = Color(0xFF2E6FD8); // vivid blue
  static const accentSoft = Color(0xFF4A7CC7);
}

// ─── Page ─────────────────────────────────────────────────────────────────────

class BlueThemePage extends StatefulWidget {
  const BlueThemePage({super.key});

  @override
  State<BlueThemePage> createState() => _BlueThemePageState();
}

class _BlueThemePageState extends State<BlueThemePage> {
  double _volume = 0.6;
  double _brightness = 0.4;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _BlueAppBar(),
        Expanded(
          child: Container(
            color: _Blue.surface,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              children: [
                // Summary card
                _SummaryCard(),
                const SizedBox(height: 20),

                // Quick actions
                _label('Quick Actions'),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _BlueIconButton(icon: Icons.send_outlined, label: 'Send'),
                    _BlueIconButton(icon: Icons.download_outlined, label: 'Save'),
                    _BlueIconButton(icon: Icons.share_outlined, label: 'Share'),
                    _BlueIconButton(icon: Icons.more_horiz, label: 'More'),
                  ],
                ),

                const SizedBox(height: 28),
                _label('Activity'),
                const SizedBox(height: 14),
                _ActivityCard(),

                const SizedBox(height: 28),
                _label('Controls'),
                const SizedBox(height: 14),
                _BlueCard(
                  flat: true,
                  child: Column(
                    children: [
                      _ControlRow(
                        icon: Icons.volume_up_outlined,
                        label: 'Volume',
                        value: _volume,
                        onChanged: (v) => setState(() => _volume = v),
                      ),
                      const SizedBox(height: 20),
                      _ControlRow(
                        icon: Icons.brightness_6_outlined,
                        label: 'Brightness',
                        value: _brightness,
                        onChanged: (v) => setState(() => _brightness = v),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),
                _label('Recent'),
                const SizedBox(height: 14),
                ..._recentItems.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _RecentRow(item: item),
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _label(String text) => Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: _Blue.icon.withValues(alpha: 0.4),
          letterSpacing: 1.5,
        ),
      );
}

// ─── App bar ──────────────────────────────────────────────────────────────────

class _BlueAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: _Blue.surface,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dashboard',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: _Blue.icon,
                    letterSpacing: 0.3,
                  ),
                ),
                Text(
                  'Good morning, Mohammed',
                  style: TextStyle(
                    fontSize: 13,
                    color: _Blue.icon.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
          _SmallBlueButton(icon: Icons.notifications_outlined),
          const SizedBox(width: 8),
          _SmallBlueButton(icon: Icons.settings_outlined),
        ],
      ),
    );
  }
}

// ─── Summary hero card ────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const LongShadowRRectPainter(
        borderRadius: 24,
        shadowLength: 20,
        shadowOpacity: 0.08,
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF3A72D8), Color(0xFF2455A8)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  'Total Balance',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    letterSpacing: 0.3,
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                  child: const Text(
                    '▲ 12.4%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              '\$24,830.00',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _MiniStat(label: 'Income', value: '+\$3,200'),
                const SizedBox(width: 24),
                _MiniStat(label: 'Expenses', value: '-\$1,450'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.white60)),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white)),
      ],
    );
  }
}

// ─── Activity card ─────────────────────────────────────────────────────────────

class _ActivityCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bars = [0.4, 0.7, 0.5, 0.9, 0.6, 0.8, 0.45];
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return _BlueCard(
      flat: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('This Week',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _Blue.icon)),
              Text('See all',
                  style: TextStyle(
                      fontSize: 13,
                      color: _Blue.accent)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 80,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(bars.length, (i) {
                final active = i == 3; // Thursday is highlighted
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 28,
                      height: bars[i] * 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: active
                            ? _Blue.accent
                            : _Blue.accentSoft.withValues(alpha: 0.25),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(days[i],
                        style: TextStyle(
                            fontSize: 11,
                            color: active
                                ? _Blue.accent
                                : _Blue.icon.withValues(alpha: 0.4))),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Blue slider ──────────────────────────────────────────────────────────────

class _ControlRow extends StatelessWidget {
  const _ControlRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 22, color: _Blue.icon),
        const SizedBox(width: 12),
        SizedBox(
          width: 72,
          child: Text(label,
              style: const TextStyle(fontSize: 14, color: _Blue.icon)),
        ),
        Expanded(child: _BlueSlider(value: value, onChanged: onChanged)),
        const SizedBox(width: 10),
        Text(
          '${(value * 100).round()}%',
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _Blue.accentSoft),
        ),
      ],
    );
  }
}

class _BlueSlider extends StatefulWidget {
  const _BlueSlider({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<_BlueSlider> createState() => _BlueSliderState();
}

class _BlueSliderState extends State<_BlueSlider> {
  static const _trackHeight = 8.0;
  static const _thumbSize = 24.0;

  void _onPanUpdate(DragUpdateDetails details, double trackWidth) {
    final box = context.findRenderObject() as RenderBox;
    final dx = box.globalToLocal(details.globalPosition).dx;
    widget.onChanged((dx / trackWidth).clamp(0.0, 1.0));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final trackWidth = constraints.maxWidth;
      final thumbX = widget.value * (trackWidth - _thumbSize);

      return GestureDetector(
        onPanUpdate: (d) => _onPanUpdate(d, trackWidth),
        onPanEnd: (_) => HapticFeedback.lightImpact(),
        child: SizedBox(
          height: _thumbSize + 4,
          child: Stack(alignment: Alignment.centerLeft, children: [
            Positioned.fill(
              top: (_thumbSize + 4 - _trackHeight) / 2,
              bottom: (_thumbSize + 4 - _trackHeight) / 2,
              child: CustomPaint(
                painter: const InsetRRectPainter(borderRadius: 4, depth: 3),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: _Blue.surface,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: (_thumbSize + 4 - _trackHeight) / 2,
              bottom: (_thumbSize + 4 - _trackHeight) / 2,
              width: thumbX + _thumbSize / 2,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: _Blue.accent.withValues(alpha: 0.5),
                ),
              ),
            ),
            Positioned(
              left: thumbX,
              top: 2,
              child: CustomPaint(
                painter: const LongShadowCirclePainter(
                  shadowLength: 6,
                  shadowOpacity: 0.1,
                  highlightBlur: 4,
                  highlightOffset: Offset(-1.5, -1.5),
                ),
                child: Container(
                  width: _thumbSize,
                  height: _thumbSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _Blue.raised,
                  ),
                ),
              ),
            ),
          ]),
        ),
      );
    });
  }
}

// ─── Recent items ─────────────────────────────────────────────────────────────

class _RecentItem {
  const _RecentItem(
      {required this.title,
      required this.subtitle,
      required this.icon,
      required this.amount,
      required this.positive});

  final String title;
  final String subtitle;
  final IconData icon;
  final String amount;
  final bool positive;
}

const _recentItems = [
  _RecentItem(
    title: 'Freelance Payment',
    subtitle: 'Mar 28 · Design work',
    icon: Icons.work_outline,
    amount: '+\$1,200',
    positive: true,
  ),
  _RecentItem(
    title: 'Cloud Subscription',
    subtitle: 'Mar 27 · Monthly',
    icon: Icons.cloud_outlined,
    amount: '-\$29',
    positive: false,
  ),
  _RecentItem(
    title: 'App Store Revenue',
    subtitle: 'Mar 26 · Ma3oon',
    icon: Icons.phone_android_outlined,
    amount: '+\$340',
    positive: true,
  ),
];

class _RecentRow extends StatelessWidget {
  const _RecentRow({required this.item});

  final _RecentItem item;

  @override
  Widget build(BuildContext context) {
    return _BlueCard(
      flat: true,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _Blue.accent.withValues(alpha: 0.12),
            ),
            child: Icon(item.icon, size: 20, color: _Blue.accentSoft),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _Blue.icon)),
                const SizedBox(height: 2),
                Text(item.subtitle,
                    style: TextStyle(
                        fontSize: 12,
                        color: _Blue.icon.withValues(alpha: 0.45))),
              ],
            ),
          ),
          Text(
            item.amount,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: item.positive
                  ? const Color(0xFF3DAD6B)
                  : const Color(0xFFD45A5A),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Blue-tinted card ─────────────────────────────────────────────────────────

class _BlueCard extends StatelessWidget {
  const _BlueCard({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.flat = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final container = Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: _Blue.raised,
      ),
      child: child,
    );

    if (flat) return container;

    return CustomPaint(
      painter: const LongShadowRRectPainter(
        borderRadius: 20,
        shadowLength: 16,
        shadowOpacity: 0.07,
      ),
      child: container,
    );
  }
}

// ─── Blue icon button ─────────────────────────────────────────────────────────

class _BlueIconButton extends StatefulWidget {
  const _BlueIconButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  State<_BlueIconButton> createState() => _BlueIconButtonState();
}

class _BlueIconButtonState extends State<_BlueIconButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 100),
        reverseDuration: const Duration(milliseconds: 200));
    _anim = CurvedAnimation(
        parent: _ctrl, curve: Curves.easeIn, reverseCurve: Curves.easeOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        HapticFeedback.heavyImpact();
        _ctrl.forward();
      },
      onTapUp: (_) {
        HapticFeedback.lightImpact();
        _ctrl.reverse();
      },
      onTapCancel: _ctrl.reverse,
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _anim,
            builder: (context, child) {
              final t = _anim.value;
              return CustomPaint(
                painter: LongShadowCirclePainter(
                  shadowLength: (16 * (1 - t)).round(),
                  highlightBlur: 8 * (1 - t),
                  highlightOffset: Offset(-3 * (1 - t), -3 * (1 - t)),
                ),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.lerp(_Blue.raised, _Blue.surface, t),
                  ),
                  child: Icon(widget.icon, size: 24, color: _Blue.accentSoft),
                ),
              );
            },
          ),
          const SizedBox(height: 6),
          Text(widget.label,
              style: TextStyle(
                  fontSize: 11,
                  color: _Blue.icon.withValues(alpha: 0.6))),
        ],
      ),
    );
  }
}

// ─── Small blue app bar button ────────────────────────────────────────────────

class _SmallBlueButton extends StatefulWidget {
  const _SmallBlueButton({required this.icon});

  final IconData icon;

  @override
  State<_SmallBlueButton> createState() => _SmallBlueButtonState();
}

class _SmallBlueButtonState extends State<_SmallBlueButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 100),
        reverseDuration: const Duration(milliseconds: 200));
    _anim = CurvedAnimation(
        parent: _ctrl, curve: Curves.easeIn, reverseCurve: Curves.easeOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        HapticFeedback.heavyImpact();
        _ctrl.forward();
      },
      onTapUp: (_) {
        HapticFeedback.lightImpact();
        _ctrl.reverse();
      },
      onTapCancel: _ctrl.reverse,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (context, child) {
          final t = _anim.value;
          return CustomPaint(
            painter: LongShadowCirclePainter(
              shadowLength: (10 * (1 - t)).round(),
              highlightBlur: 6 * (1 - t),
              highlightOffset: Offset(-2 * (1 - t), -2 * (1 - t)),
            ),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.lerp(_Blue.raised, _Blue.surface, t),
              ),
              child: Icon(widget.icon, size: 20, color: _Blue.icon),
            ),
          );
        },
      ),
    );
  }
}
