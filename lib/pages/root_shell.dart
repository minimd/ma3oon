import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import 'blue_theme_page.dart';
import 'cards_list_page.dart';
import 'profile_page.dart';
import 'showcase_page.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  static const _pages = [
    ShowcasePage(),
    CardsListPage(),
    BlueThemePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeuColors.surface,
      body: SafeArea(
        child: _pages[_index],
      ),
      bottomNavigationBar: _NeuBottomNav(
        index: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

// ─── Bottom nav ───────────────────────────────────────────────────────────────

class _NeuBottomNav extends StatelessWidget {
  const _NeuBottomNav({required this.index, required this.onTap});

  final int index;
  final ValueChanged<int> onTap;

  static const _items = [
    (icon: Icons.home_outlined, label: 'Widgets'),
    (icon: Icons.folder_outlined, label: 'Projects'),
    (icon: Icons.water_drop_outlined, label: 'Blue'),
    (icon: Icons.person_outline, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: NeuColors.raised,
        boxShadow: [
          BoxShadow(
            color: Color(0x18000000),
            offset: Offset(0, -4),
            blurRadius: 12,
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 10, bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (i) {
          final selected = index == i;
          final item = _items[i];
          return GestureDetector(
            onTap: () => onTap(i),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: selected
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: NeuColors.accent.withValues(alpha: 0.1),
                    )
                  : null,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.icon,
                    size: 24,
                    color: selected
                        ? NeuColors.accent
                        : NeuColors.icon.withValues(alpha: 0.4),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight:
                          selected ? FontWeight.w600 : FontWeight.w400,
                      color: selected
                          ? NeuColors.accent
                          : NeuColors.icon.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
