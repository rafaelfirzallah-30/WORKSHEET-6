import 'package:flutter/material.dart';
import '../core/student_identity.dart';

/// Tahap 3: Lifting State Up & Single Source of Truth
class Tahap03LiftingStateDemo extends StatefulWidget {
  const Tahap03LiftingStateDemo({super.key});

  @override
  State<Tahap03LiftingStateDemo> createState() => _Tahap03LiftingStateDemoState();
}

class _Tahap03LiftingStateDemoState extends State<Tahap03LiftingStateDemo> {
  // Single Source of Truth berada pada ancestor terdekat
  bool favorite = true;

  void _onFavoriteChanged() {
    setState(() {
      favorite = !favorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 3: Lifting State Up'),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: scheme.primaryContainer,
              child: const ListTile(
                leading: Icon(Icons.verified),
                title: Text(studentHeaderLabel,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Single Source of Truth di Parent Widget'),
              ),
            ),
            const SizedBox(height: 14),
            _StatusBadgeWidget(isFavorite: favorite),
            const SizedBox(height: 12),
            _CourseCardPreview(
              title: 'MOB05 • State Management',
              subtitle: '3 SKS • Arsitektur State',
              isFavorite: favorite,
              onFavoriteChanged: _onFavoriteChanged,
            ),
            const SizedBox(height: 12),
            Card(
              color: Colors.green.shade50,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Konsistensi State:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      'Badge status & CourseCard membaca variabel `favorite` yang sama (${favorite ? "TRUE" : "FALSE"}), sehingga tidak mungkin berbeda nilai.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadgeWidget extends StatelessWidget {
  const _StatusBadgeWidget({required this.isFavorite});
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isFavorite ? Colors.red.shade50 : Colors.grey.shade200,
          child: Icon(Icons.favorite,
              color: isFavorite ? Colors.red : Colors.grey),
        ),
        title: const Text('Widget A: Header Status Favorite'),
        subtitle: Text(isFavorite ? 'Tersimpan sebagai Favorite' : 'Belum difavoritkan'),
      ),
    );
  }
}

class _CourseCardPreview extends StatelessWidget {
  const _CourseCardPreview({
    required this.title,
    required this.subtitle,
    required this.isFavorite,
    required this.onFavoriteChanged,
  });

  final String title;
  final String subtitle;
  final bool isFavorite;
  final VoidCallback onFavoriteChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Widget B: $subtitle'),
        trailing: FilledButton.icon(
          onPressed: onFavoriteChanged,
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, size: 18),
          label: Text(isFavorite ? 'Favorit' : 'Sukai'),
        ),
      ),
    );
  }
}
