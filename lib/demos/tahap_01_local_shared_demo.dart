import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class Tahap01LocalSharedDemo extends StatefulWidget {
  const Tahap01LocalSharedDemo({super.key});

  @override
  State<Tahap01LocalSharedDemo> createState() => _Tahap01LocalSharedDemoState();
}

class _Tahap01LocalSharedDemoState extends State<Tahap01LocalSharedDemo> {
  // Local state: hanya dibutuhkan oleh widget ini sendiri
  bool isFavorite = false;
  bool showDetail = true;

  static const _stateCatalog = [
    ('Search query TextField', 'Local', 'Hanya dipakai halaman daftar course.'),
    ('Expand / collapse detail', 'Local', 'Efek UI sementara pada satu kartu.'),
    ('Status loading form', 'Local', 'Hanya mengontrol tombol kirim feedback.'),
    ('Daftar courses dari JSON', 'Shared', 'Dipakai Home, Courses, dan Detail.'),
    ('Favorites mata kuliah', 'Shared', 'Harus sinkron di list, detail, favorites.'),
    ('Identitas / profil user', 'Shared', 'Ditampilkan di banyak screen.'),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 1: Local vs Shared State'),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: scheme.primaryContainer,
            child: const ListTile(
              leading: Icon(Icons.person),
              title: Text(studentHeaderLabel,
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Identifikasi Local State & Shared State'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text('Demo Local State (setState)',
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.bold)),
                      ),
                      IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() => isFavorite = !isFavorite);
                        },
                      ),
                    ],
                  ),
                  Text('MOB05 - State Management (3 SKS)',
                      style: TextStyle(color: Colors.grey.shade800)),
                  const SizedBox(height: 6),
                  Text(
                    isFavorite
                        ? 'Favorite lokal sementara: AKTIF'
                        : 'Favorite lokal sementara: NONAKTIF',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isFavorite ? Colors.red.shade700 : Colors.grey,
                    ),
                  ),
                  if (showDetail) ...[
                    const SizedBox(height: 8),
                    const Text(
                      'Local state seperti showDetail dan isFavorite sementara cukup memakai setState() karena tidak dipakai screen lain.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => setState(() => showDetail = !showDetail),
                    icon: Icon(
                        showDetail ? Icons.visibility_off : Icons.visibility),
                    label: Text(
                        showDetail ? 'Sembunyikan Detail' : 'Tampilkan Detail'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text('Klasifikasi 6 State Course Explorer',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          for (final item in _stateCatalog)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                dense: true,
                title: Text(item.$1,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(item.$3),
                trailing: Chip(
                  label: Text(item.$2,
                      style: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.bold)),
                  backgroundColor: item.$2 == 'Local'
                      ? Colors.green.shade50
                      : Colors.blue.shade50,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
