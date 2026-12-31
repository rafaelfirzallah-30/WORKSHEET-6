import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

Future<Map<String, dynamic>> loadStudentJson({
  String assetPath = 'assets/data/student_data.json',
}) async {
  final jsonString = await rootBundle.loadString(assetPath);
  final decoded = jsonDecode(jsonString);
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('Struktur root JSON harus berupa objek.');
  }
  return decoded;
}

/// Fallback dan data awal sesuai assets/data/student_data.json (Worksheet 4)
const List<Map<String, dynamic>> initialCourses = [
  {
    'code': 'MOB01',
    'title': 'Git & GitHub',
    'credits': 2,
    'status': 'done',
    'category': 'Version Control',
    'description':
        'Dasar version control menggunakan Git, branching, commit bertahap, dan kolaborasi melalui GitHub.',
  },
  {
    'code': 'MOB02',
    'title': 'Dart Fundamentals',
    'credits': 2,
    'status': 'done',
    'category': 'Bahasa Pemrograman',
    'description':
        'Tipe data, null safety, collection, fungsi, OOP, dan asynchronous programming di Dart.',
  },
  {
    'code': 'MOB03',
    'title': 'Flutter UI Fundamentals',
    'credits': 3,
    'status': 'active',
    'category': 'Antarmuka Pengguna',
    'description':
        'Membangun antarmuka Flutter dengan widget dasar, layout Row/Column, ListView, dan JSON statik.',
  },
  {
    'code': 'MOB04',
    'title': 'Responsive Layout & Navigation',
    'credits': 2,
    'status': 'active',
    'category': 'Routing & Navigasi',
    'description':
        'MediaQuery, LayoutBuilder, breakpoint adaptif, Navigator push/pop, NavigationBar, dan NavigationRail.',
  },
  {
    'code': 'MOB05',
    'title': 'State Management',
    'credits': 3,
    'status': 'planned',
    'category': 'Arsitektur State',
    'description':
        'Pengelolaan state skala aplikasi menggunakan Provider, Riverpod, atau arsitektur reaktif lainnya.',
  },
  {
    'code': 'MOB06',
    'title': 'User Interaction & Forms',
    'credits': 2,
    'status': 'planned',
    'category': 'Interaksi Pengguna',
    'description':
        'InkWell, GestureDetector, validasi Form/TextFormField, SnackBar, Dialog, dan umpan balik pengguna.',
  },
];
