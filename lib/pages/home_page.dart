import 'package:flutter/material.dart';
import '../widgets/student_identity_banner.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.totalCourses,
    required this.activeCourses,
    required this.favoriteCount,
    required this.onExploreCourses,
  });

  final int totalCourses;
  final int activeCourses;
  final int favoriteCount;
  final VoidCallback onExploreCourses;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final category = screenWidth < 600
        ? 'Compact'
        : screenWidth < 840
            ? 'Medium'
            : 'Expanded';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StudentIdentityBanner(
            trailing: Chip(
              label: Text(category),
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final stats = [
                _StatCard(
                  icon: Icons.menu_book,
                  label: 'Total Course',
                  value: '$totalCourses',
                  color: Colors.blue,
                ),
                _StatCard(
                  icon: Icons.play_circle_fill,
                  label: 'Active',
                  value: '$activeCourses',
                  color: Colors.teal,
                ),
                _StatCard(
                  icon: Icons.favorite,
                  label: 'Favorite',
                  value: '$favoriteCount',
                  color: Colors.red,
                ),
              ];

              if (constraints.maxWidth < 520) {
                return Column(
                  children: [
                    for (int i = 0; i < stats.length; i++) ...[
                      stats[i],
                      if (i < stats.length - 1) const SizedBox(height: 10),
                    ],
                  ],
                );
              }

              return Row(
                children: [
                  for (int i = 0; i < stats.length; i++) ...[
                    Expanded(child: stats[i]),
                    if (i < stats.length - 1) const SizedBox(width: 12),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ringkasan Praktikum Pertemuan 5',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(label: Text('MediaQuery')),
                      Chip(label: Text('LayoutBuilder')),
                      Chip(label: Text('GridView')),
                      Chip(label: Text('Navigator')),
                      Chip(label: Text('NavigationRail')),
                      Chip(label: Text('Form Validation')),
                    ],
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: onExploreCourses,
                    icon: const Icon(Icons.explore),
                    label: const Text('Jelajahi Courses'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final MaterialColor color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.shade50,
              child: Icon(icon, color: color.shade700),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
