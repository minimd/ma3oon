import 'package:flutter/material.dart';

import '../theme/neu_colors.dart';
import '../widgets/neu_app_bar.dart';
import '../widgets/neu_card.dart';
import '../widgets/neu_progress.dart';

class CardsListPage extends StatefulWidget {
  const CardsListPage({super.key});

  @override
  State<CardsListPage> createState() => _CardsListPageState();
}

class _CardsListPageState extends State<CardsListPage> {
  final _tasks = [
    _Task(
      title: 'Design System',
      subtitle: 'Build neumorphic component library',
      icon: Icons.palette_outlined,
      progress: 0.85,
      tag: 'Design',
      tagColor: Color(0xFF4A7CC7),
      daysLeft: 2,
    ),
    _Task(
      title: 'API Integration',
      subtitle: 'Connect REST endpoints to UI',
      icon: Icons.cloud_outlined,
      progress: 0.5,
      tag: 'Backend',
      tagColor: Color(0xFF5BAD7B),
      daysLeft: 5,
    ),
    _Task(
      title: 'User Onboarding',
      subtitle: 'Create welcome flow screens',
      icon: Icons.person_outline,
      progress: 0.2,
      tag: 'UX',
      tagColor: Color(0xFFD4845A),
      daysLeft: 10,
    ),
    _Task(
      title: 'Push Notifications',
      subtitle: 'Firebase FCM setup and testing',
      icon: Icons.notifications_outlined,
      progress: 0.65,
      tag: 'Mobile',
      tagColor: Color(0xFF9B6CC7),
      daysLeft: 3,
    ),
    _Task(
      title: 'Analytics Dashboard',
      subtitle: 'Charts and KPI summary screen',
      icon: Icons.bar_chart_outlined,
      progress: 0.1,
      tag: 'Data',
      tagColor: Color(0xFF4A7CC7),
      daysLeft: 14,
    ),
    _Task(
      title: 'App Store Release',
      subtitle: 'Prepare screenshots and metadata',
      icon: Icons.rocket_launch_outlined,
      progress: 0.4,
      tag: 'Deploy',
      tagColor: Color(0xFF5BAD7B),
      daysLeft: 7,
    ),
  ];

  bool _gridView = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NeuAppBar(
          title: 'Projects',
          actions: [
            NeuAppBarButton(
              icon: Icons.search_outlined,
              onTap: () {},
            ),
            NeuAppBarButton(
              icon: _gridView ? Icons.list_outlined : Icons.grid_view_outlined,
              onTap: () => setState(() => _gridView = !_gridView),
            ),
            NeuAppBarButton(
              icon: Icons.add,
              onTap: () {},
            ),
          ],
        ),
        // Filter chips
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(label: 'All', selected: true),
                const SizedBox(width: 8),
                _FilterChip(label: 'Active'),
                const SizedBox(width: 8),
                _FilterChip(label: 'Design'),
                const SizedBox(width: 8),
                _FilterChip(label: 'Backend'),
                const SizedBox(width: 8),
                _FilterChip(label: 'Mobile'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: _gridView ? _buildGrid() : _buildList(),
        ),
      ],
    );
  }

  Widget _buildList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: _tasks.length,
      separatorBuilder: (context, i) => const SizedBox(height: 14),
      itemBuilder: (context, i) => _TaskCard(task: _tasks[i]),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.95,
      ),
      itemCount: _tasks.length,
      itemBuilder: (context, i) => _TaskCardCompact(task: _tasks[i]),
    );
  }
}

// ─── Data model ──────────────────────────────────────────────────────────────

class _Task {
  const _Task({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.progress,
    required this.tag,
    required this.tagColor,
    required this.daysLeft,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final double progress;
  final String tag;
  final Color tagColor;
  final int daysLeft;
}

// ─── List card ───────────────────────────────────────────────────────────────

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.task});

  final _Task task;

  @override
  Widget build(BuildContext context) {
    return NeuCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.tagColor.withValues(alpha: 0.12),
                ),
                child: Icon(task.icon, size: 22, color: task.tagColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: NeuColors.icon,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      task.subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: NeuColors.icon.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              _Tag(label: task.tag, color: task.tagColor),
            ],
          ),
          const SizedBox(height: 14),
          NeuProgressBar(value: task.progress, height: 8),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(task.progress * 100).round()}%',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: task.tagColor,
                ),
              ),
              Text(
                '${task.daysLeft}d left',
                style: TextStyle(
                  fontSize: 12,
                  color: NeuColors.icon.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Grid card ───────────────────────────────────────────────────────────────

class _TaskCardCompact extends StatelessWidget {
  const _TaskCardCompact({required this.task});

  final _Task task;

  @override
  Widget build(BuildContext context) {
    return NeuCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.tagColor.withValues(alpha: 0.12),
                ),
                child: Icon(task.icon, size: 20, color: task.tagColor),
              ),
              _Tag(label: task.tag, color: task.tagColor),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            task.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: NeuColors.icon,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            task.subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: NeuColors.icon.withValues(alpha: 0.5),
            ),
          ),
          const Spacer(),
          NeuProgressBar(value: task.progress, height: 6),
          const SizedBox(height: 6),
          Text(
            '${(task.progress * 100).round()}% · ${task.daysLeft}d left',
            style: TextStyle(
              fontSize: 11,
              color: NeuColors.icon.withValues(alpha: 0.4),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shared chips ─────────────────────────────────────────────────────────────

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color.withValues(alpha: 0.12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: selected ? NeuColors.accent : NeuColors.raised,
        boxShadow: selected
            ? null
            : const [
                BoxShadow(
                  color: Color(0x12000000),
                  offset: Offset(2, 2),
                  blurRadius: 6,
                ),
              ],
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : NeuColors.icon.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}
