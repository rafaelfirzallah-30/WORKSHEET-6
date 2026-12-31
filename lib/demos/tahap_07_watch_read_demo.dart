import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/student_identity.dart';
import '../course_provider.dart';

/// Tahap 7: Membedakan context.watch(), context.read(), dan Consumer
class Tahap07WatchReadDemo extends StatelessWidget {
  const Tahap07WatchReadDemo({super.key});

  static const _items = [
    ('MOB01', 'Git & GitHub'),
    ('MOB02', 'Dart Fundamentals'),
    ('MOB05', 'State Management'),
  ];

  @override
  Widget build(BuildContext context) {
    // watch(): listen perubahan dan memicu rebuild saat favorite berubah
    final provider = context.watch<CourseProvider>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 7: watch / read / Consumer'),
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
                leading: Icon(Icons.visibility),
                title: Text(studentHeaderLabel,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('watch() -> UI | read() -> aksi | Consumer -> area kecil'),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.favorite, color: Colors.red),
                title: Text('Total Favorite (watch): ${provider.favorites.length}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Rebuild counter: ${provider.notifyCount}x'),
              ),
            ),
            const SizedBox(height: 8),
            // Consumer membatasi rebuild hanya pada badge kecil ini
            Consumer<CourseProvider>(
              builder: (context, p, _) => Card(
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Consumer Badge: ${p.favorites.isEmpty ? "Belum ada" : p.favorites.join(", ")}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            for (final item in _items)
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text('${item.$1} - ${item.$2}',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('onPressed memakai context.read()'),
                  trailing: IconButton(
                    icon: Icon(
                      provider.isFavorite(item.$1)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: provider.isFavorite(item.$1)
                          ? Colors.red
                          : Colors.grey,
                    ),
                    onPressed: () {
                      // read(): memanggil aksi tanpa listen
                      context.read<CourseProvider>().toggleFavorite(item.$1);
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
