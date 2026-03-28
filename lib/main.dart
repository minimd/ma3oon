import 'package:flutter/material.dart';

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

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LongShadowPainter(),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFF0F0F0),
        ),
        child: Center(
          child: Icon(
            icon,
            size: 28,
            color: const Color(0xFF5A6070),
          ),
        ),
      ),
    );
  }
}

class _LongShadowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final shadowLength = 40;

    // Draw stacked circles from far to near to create the long shadow
    for (int i = shadowLength; i > 0; i--) {
      final opacity = 0.06 * (1 - i / shadowLength);
      final paint = Paint()..color = Colors.black.withValues(alpha: opacity);
      canvas.drawCircle(
        center + Offset(i.toDouble(), i.toDouble()),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
