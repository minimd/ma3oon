import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import '../widgets/neu_app_bar.dart';
import '../widgets/neu_button.dart';
import '../widgets/neu_card.dart';
import '../widgets/neu_progress.dart';
import '../widgets/neu_toggle.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _emailNotifs = true;
  bool _pushNotifs = false;
  bool _weeklyReport = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NeuAppBar(
          title: 'Profile',
          actions: [
            NeuAppBarButton(icon: Icons.edit_outlined, onTap: () {}),
          ],
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
            children: [
              // Avatar + name
              Center(
                child: Column(
                  children: [
                    _Avatar(),
                    const SizedBox(height: 16),
                    const Text(
                      'Mohammed Bahaa',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: NeuColors.icon,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Flutter Developer',
                      style: TextStyle(
                        fontSize: 14,
                        color: NeuColors.icon.withValues(alpha: 0.5),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        NeuPillButton(
                          label: 'Message',
                          icon: Icons.chat_bubble_outline,
                          onTap: () {},
                        ),
                        const SizedBox(width: 12),
                        NeuPillButton(
                          label: 'Follow',
                          icon: Icons.person_add_outlined,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Stats row
              Row(
                children: [
                  Expanded(child: _StatCard(value: '24', label: 'Projects')),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(value: '138', label: 'Tasks Done')),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(value: '4.9', label: 'Rating')),
                ],
              ),

              const SizedBox(height: 28),
              _sectionLabel('Skills'),
              const SizedBox(height: 14),
              NeuCard(
                flat: true,
                child: Column(
                  children: const [
                    _SkillRow(label: 'Flutter', value: 0.9),
                    SizedBox(height: 16),
                    _SkillRow(label: 'Dart', value: 0.85),
                    SizedBox(height: 16),
                    _SkillRow(label: 'UI Design', value: 0.7),
                    SizedBox(height: 16),
                    _SkillRow(label: 'Firebase', value: 0.6),
                  ],
                ),
              ),

              const SizedBox(height: 28),
              _sectionLabel('Notifications'),
              const SizedBox(height: 14),
              NeuCard(
                flat: true,
                child: Column(
                  children: [
                    _SettingsRow(
                      icon: Icons.email_outlined,
                      label: 'Email Notifications',
                      value: _emailNotifs,
                      onChanged: (v) => setState(() => _emailNotifs = v),
                    ),
                    const Divider(height: 24, color: Color(0xFFDCDCDC)),
                    _SettingsRow(
                      icon: Icons.phone_android_outlined,
                      label: 'Push Notifications',
                      value: _pushNotifs,
                      onChanged: (v) => setState(() => _pushNotifs = v),
                    ),
                    const Divider(height: 24, color: Color(0xFFDCDCDC)),
                    _SettingsRow(
                      icon: Icons.bar_chart_outlined,
                      label: 'Weekly Report',
                      value: _weeklyReport,
                      onChanged: (v) => setState(() => _weeklyReport = v),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),
              _sectionLabel('Account'),
              const SizedBox(height: 14),
              NeuCard(
                flat: true,
                child: Column(
                  children: [
                    _MenuRow(icon: Icons.lock_outline, label: 'Change Password'),
                    const Divider(height: 24, color: Color(0xFFDCDCDC)),
                    _MenuRow(icon: Icons.language_outlined, label: 'Language'),
                    const Divider(height: 24, color: Color(0xFFDCDCDC)),
                    _MenuRow(
                      icon: Icons.logout_outlined,
                      label: 'Sign Out',
                      color: const Color(0xFFD45A5A),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionLabel(String text) => Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: NeuColors.icon.withValues(alpha: 0.35),
          letterSpacing: 1.5,
        ),
      );
}

// ─── Avatar ──────────────────────────────────────────────────────────────────

class _Avatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: NeuColors.raised,
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A000000),
                offset: Offset(4, 4),
                blurRadius: 10,
              ),
              BoxShadow(
                color: Colors.white,
                offset: Offset(-4, -4),
                blurRadius: 10,
              ),
            ],
          ),
          child: const Icon(Icons.person, size: 48, color: NeuColors.accent),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: NeuColors.accent,
            ),
            child: const Icon(Icons.camera_alt, size: 13, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

// ─── Stat card ───────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return NeuCard(
      flat: true,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: NeuColors.accent,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: NeuColors.icon.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Skill row ───────────────────────────────────────────────────────────────

class _SkillRow extends StatelessWidget {
  const _SkillRow({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, color: NeuColors.icon),
          ),
        ),
        Expanded(child: NeuProgressBar(value: value, height: 8)),
        const SizedBox(width: 10),
        Text(
          '${(value * 100).round()}%',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: NeuColors.accent,
          ),
        ),
      ],
    );
  }
}

// ─── Settings row ─────────────────────────────────────────────────────────────

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 22, color: NeuColors.icon),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label,
              style: const TextStyle(fontSize: 15, color: NeuColors.icon)),
        ),
        NeuToggle(value: value, onChanged: onChanged),
      ],
    );
  }
}

// ─── Menu row ─────────────────────────────────────────────────────────────────

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    this.color = NeuColors.icon,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 22, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label,
              style: TextStyle(fontSize: 15, color: color)),
        ),
        Icon(Icons.chevron_right,
            size: 20, color: NeuColors.icon.withValues(alpha: 0.3)),
      ],
    );
  }
}
