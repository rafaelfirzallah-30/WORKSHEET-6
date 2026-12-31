import 'package:flutter/material.dart';
import '../core/student_identity.dart';

class CourseDetailPage extends StatefulWidget {
  const CourseDetailPage({
    super.key,
    required this.course,
    required this.isInitiallyFavorite,
  });

  final Map<String, dynamic> course;
  final bool isInitiallyFavorite;

  @override
  State<CourseDetailPage> createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends State<CourseDetailPage> {
  late bool _isFavorite = widget.isInitiallyFavorite;

  Future<void> _confirmAction() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Konfirmasi Favorite'),
        content: Text(
          _isFavorite
              ? 'Hapus "${widget.course['title']}" dari daftar favorite?'
              : 'Tambahkan "${widget.course['title']}" ke daftar favorite?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Ya'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _isFavorite = !_isFavorite);
    Navigator.pop(context, _isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('${course['code']} - Detail Course'),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context, _isFavorite),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: scheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const Icon(Icons.person_pin, size: 28),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Mahasiswa: $studentLabel',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                course['title'] as String? ?? '-',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.tag, size: 16),
                    label: Text(course['code'] as String? ?? '-'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.schedule, size: 16),
                    label: Text('${course['credits']} SKS'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.flag, size: 16),
                    label: Text(
                      (course['status'] as String? ?? 'planned').toUpperCase(),
                    ),
                  ),
                  Chip(
                    avatar: const Icon(Icons.category, size: 16),
                    label: Text(course['category'] as String? ?? '-'),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'Deskripsi Mata Kuliah',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                course['description'] as String? ??
                    'Materi praktikum pengembangan aplikasi mobile Flutter.',
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                onPressed: _confirmAction,
                icon: Icon(
                  _isFavorite ? Icons.favorite_border : Icons.favorite,
                ),
                label: Text(
                  _isFavorite
                      ? 'Hapus dari Favorite'
                      : 'Simpan sebagai Favorite',
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context, _isFavorite),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
