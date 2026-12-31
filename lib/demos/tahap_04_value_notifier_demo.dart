import 'package:flutter/material.dart';
import '../core/student_identity.dart';

/// Tahap 4: ValueNotifier dan ValueListenableBuilder
class Tahap04ValueNotifierDemo extends StatefulWidget {
  const Tahap04ValueNotifierDemo({super.key});

  @override
  State<Tahap04ValueNotifierDemo> createState() => _Tahap04ValueNotifierDemoState();
}

class _Tahap04ValueNotifierDemoState extends State<Tahap04ValueNotifierDemo> {
  final ValueNotifier<int> favoriteCounter = ValueNotifier<int>(2);
  int _parentBuildCount = 0;

  @override
  void dispose() {
    favoriteCounter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _parentBuildCount++;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 4: ValueNotifier'),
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
                leading: Icon(Icons.bolt),
                title: Text(studentHeaderLabel,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('ValueNotifier<int> + ValueListenableBuilder'),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text('Jumlah Favorite (Reactive)',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    ValueListenableBuilder<int>(
                      valueListenable: favoriteCounter,
                      builder: (context, value, child) {
                        return Text(
                          '$value',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: scheme.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {
                            if (favoriteCounter.value > 0) favoriteCounter.value--;
                          },
                          icon: const Icon(Icons.remove),
                          label: const Text('Kurang'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.icon(
                          onPressed: () => favoriteCounter.value++,
                          icon: const Icon(Icons.add),
                          label: const Text('Tambah'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Build count parent: $_parentBuildCount',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      'Berbeda dengan setState(), ValueNotifier hanya membangun ulang widget di dalam ValueListenableBuilder, sehingga parent widget tetap efisien dan tidak ikut di-rebuild.',
                      style: TextStyle(fontSize: 13),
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
