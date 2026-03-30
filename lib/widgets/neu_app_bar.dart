import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import 'neu_button.dart';

/// Neumorphic app bar. Drop it at the top of any page body — not a PreferredSizeWidget,
/// just a plain widget so it lives inside SafeArea naturally.
class NeuAppBar extends StatelessWidget {
  const NeuAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions = const [],
  });

  final String title;
  final Widget? leading;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: NeuColors.surface,
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: NeuColors.icon,
                letterSpacing: 0.3,
              ),
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}

/// Small variant of NeuIconButton (40×40) suited for app bar actions.
class NeuAppBarButton extends StatelessWidget {
  const NeuAppBarButton({super.key, required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: NeuIconButton(icon: icon, size: 40, onTap: onTap),
    );
  }
}
