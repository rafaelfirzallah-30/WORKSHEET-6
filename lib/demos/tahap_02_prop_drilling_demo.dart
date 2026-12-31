import 'package:flutter/material.dart';
import '../core/student_identity.dart';

/// Tahap 2: Eksperimen keterbatasan setState() untuk shared state (prop drilling)
class Tahap02PropDrillingDemo extends StatefulWidget {
  const Tahap02PropDrillingDemo({super.key});

  @override
  State<Tahap02PropDrillingDemo> createState() => _Tahap02PropDrillingDemoState();
}

class _Tahap02PropDrillingDemoState extends State<Tahap02PropDrillingDemo> {
  final Set<String> _favorites = {'MOB05'};
  final _courses = const ['MOB01 - Git & GitHub', 'MOB02 - Dart Fundamentals', 'MOB05 - State Management'];

  void _toggleFavorite(String code) {
    setState(() {
      if (_favorites.contains(code)) {
        _favorites.remove(code);
      } else {
        _favorites.add(code);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 2: Prop Drilling & setState'),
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
                leading: Icon(Icons.account_tree),
                title: Text(studentHeaderLabel,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Parent meneruskan favorites & callback ke 2 child'),
              ),
            ),
            const SizedBox(height: 12),
            // Child 1 menerima favorites lewat constructor
            _SummaryChild(favorites: _favorites),
            const SizedBox(height: 12),
            // Child 2 menerima favorites + callback lewat constructor (prop drilling)
            Expanded(
              child: _CourseListChild(
                courses: _courses,
                favorites: _favorites,
                onToggleFavorite: _toggleFavorite,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: Colors.amber.shade50,
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Catatan: semakin dalam widget tree, semakin banyak constructor parameter & callback yang harus diteruskan berulang (prop drilling).',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryChild extends StatelessWidget {
  const _SummaryChild({required this.favorites});
  final Set<String> favorites;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.favorite, color: Colors.red),
        title: Text('Total Favorite (Child 1): ${favorites.length}',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Kode aktif: ${favorites.isEmpty ? "-" : favorites.join(", ")}'),
      ),
    );
  }
}

class _CourseListChild extends StatelessWidget {
  const _CourseListChild({
    required this.courses,
    required this.favorites,
    required this.onToggleFavorite,
  });

  final List<String> courses;
  final Set<String> favorites;
  final ValueChanged<String> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: courses.map((label) {
        final code = label.split(' - ').first;
        final isFav = favorites.contains(code);
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: const Text('Diterima via prop drilling dari Parent'),
            trailing: IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.grey),
              onPressed: () => onToggleFavorite(code),
            ),
          ),
        );
      }).toList(),
    );
  }
}
