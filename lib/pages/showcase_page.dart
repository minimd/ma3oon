import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import '../widgets/neu_app_bar.dart';
import '../widgets/neu_button.dart';
import '../widgets/neu_card.dart';
import '../widgets/neu_progress.dart';
import '../widgets/neu_slider.dart';
import '../widgets/neu_text_field.dart';
import '../widgets/neu_toggle.dart';

class ShowcasePage extends StatefulWidget {
  const ShowcasePage({super.key});

  @override
  State<ShowcasePage> createState() => _ShowcasePageState();
}

class _ShowcasePageState extends State<ShowcasePage> {
  bool _toggle1 = false;
  bool _toggle2 = true;
  double _slider = 0.4;
  double _progress = 0.65;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NeuAppBar(
          title: 'Widgets',
          actions: [
            NeuAppBarButton(icon: Icons.info_outline, onTap: () {}),
          ],
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            children: [
              _sectionTitle('Icon Buttons'),
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  NeuIconButton(icon: Icons.home_outlined),
                  NeuIconButton(icon: Icons.search_outlined),
                  NeuIconButton(icon: Icons.notifications_outlined),
                  NeuIconButton(icon: Icons.settings_outlined),
                ],
              ),

              const SizedBox(height: 36),
              _sectionTitle('Pill Buttons'),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  NeuPillButton(
                    label: 'Primary',
                    icon: Icons.send_outlined,
                    onTap: () {},
                  ),
                  NeuPillButton(label: 'Secondary', onTap: () {}),
                  const NeuPillButton(label: 'Disabled', enabled: false),
                ],
              ),

              const SizedBox(height: 36),
              _sectionTitle('Cards'),
              const SizedBox(height: 16),
              NeuCard(
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: NeuColors.surface,
                      ),
                      child: const Icon(Icons.person_outline,
                          color: NeuColors.accent, size: 26),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Mohammed Bahaa',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: NeuColors.icon)),
                          SizedBox(height: 2),
                          Text('Flutter Developer',
                              style: TextStyle(
                                  fontSize: 13, color: Color(0xFF9098A8))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              NeuCard(
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: NeuColors.surface,
                      ),
                      child: const Icon(Icons.cloud_outlined,
                          color: NeuColors.accent, size: 26),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Cloud Storage',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: NeuColors.icon)),
                          SizedBox(height: 2),
                          Text('24.3 GB of 50 GB used',
                              style: TextStyle(
                                  fontSize: 13, color: Color(0xFF9098A8))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),
              _sectionTitle('Text Fields'),
              const SizedBox(height: 16),
              const NeuTextField(hint: 'Username', icon: Icons.person_outline),
              const SizedBox(height: 14),
              const NeuTextField(
                  hint: 'Password',
                  icon: Icons.lock_outline,
                  obscureText: true),

              const SizedBox(height: 36),
              _sectionTitle('Toggles'),
              const SizedBox(height: 16),
              NeuCard(
                flat: true,
                child: Column(
                  children: [
                    _toggleRow('Notifications', Icons.notifications_outlined,
                        _toggle1, (v) => setState(() => _toggle1 = v)),
                    const Divider(height: 24, color: Color(0xFFDCDCDC)),
                    _toggleRow('Dark Mode', Icons.dark_mode_outlined, _toggle2,
                        (v) => setState(() => _toggle2 = v)),
                  ],
                ),
              ),

              const SizedBox(height: 36),
              _sectionTitle('Slider'),
              const SizedBox(height: 16),
              NeuSlider(
                  value: _slider,
                  onChanged: (v) => setState(() => _slider = v)),
              const SizedBox(height: 8),
              Text(
                '${(_slider * 100).round()}%',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13,
                    color: NeuColors.icon.withValues(alpha: 0.5)),
              ),

              const SizedBox(height: 28),
              _sectionTitle('Progress'),
              const SizedBox(height: 16),
              NeuProgressBar(value: _progress),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${(_progress * 100).round()}% complete',
                    style: TextStyle(
                        fontSize: 13,
                        color: NeuColors.icon.withValues(alpha: 0.5)),
                  ),
                  GestureDetector(
                    onTap: () => setState(() =>
                        _progress = (_progress + 0.1).clamp(0.0, 1.0)),
                    child: Text('+10%',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: NeuColors.accent)),
                  ),
                ],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) => Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: NeuColors.icon.withValues(alpha: 0.35),
          letterSpacing: 1.5,
        ),
      );

  Widget _toggleRow(String label, IconData icon, bool value,
      ValueChanged<bool> onChanged) {
    return Row(
      children: [
        Icon(icon, size: 22, color: NeuColors.icon),
        const SizedBox(width: 12),
        Expanded(
            child: Text(label,
                style: const TextStyle(fontSize: 15, color: NeuColors.icon))),
        NeuToggle(value: value, onChanged: onChanged),
      ],
    );
  }
}
