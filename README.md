# Worksheet 5 — Responsive Layout, Navigation & User Interaction

- **Nama:** Moch Rafael Firzallah
- **NIM:** 2415051083
- **Program Studi:** Pendidikan Teknik Informatika (Semester 4)
- **Repository:** https://github.com/rafaelfirzallah-30/WORKSHEET-5

## Deskripsi
Repository ini berisi seluruh tahapan praktikum **Pertemuan 5** (Tahap 0–17) yang di-commit dan di-push secara bertahap satu per satu ke GitHub, diakhiri dengan mini project **Responsive Course Explorer**.

## Struktur Project
- `lib/core/student_identity.dart` — konstanta identitas mahasiswa (`studentName`, `studentId`, `studentProgram`, `studentSemester`).
- `lib/data/course_data.dart` — data course lanjutan dari Worksheet 4 (`assets/data/student_data.json`).
- `lib/stages/tahap_01_*.dart` s.d. `tahap_16_*.dart` — arsip implementasi setiap tahap praktikum.
- `lib/widgets/` — reusable widgets (`StudentIdentityBanner`, `CourseCard`).
- `lib/pages/` — `ResponsiveShell`, `HomePage`, `CoursesPage`, `CourseDetailPage`, `ProfilePage`.
- `screenshots/` — bukti screenshot kode/terminal dan aplikasi untuk setiap tahap (Tahap 0–17).
- `WORKSHEET_5_LAPORAN.md` — laporan lengkap catatan, jawaban debugging, checklist akhir, refleksi, dan bukti screenshot.

## Menjalankan Aplikasi
```bash
flutter pub get
flutter run -d chrome
```

## Pengujian
```bash
flutter analyze
flutter test
```
