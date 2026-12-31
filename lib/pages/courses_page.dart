import 'package:flutter/material.dart';
import '../core/student_identity.dart';
import '../widgets/course_card.dart';
import 'course_detail_page.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({
    super.key,
    required this.courses,
    required this.favoriteCodes,
    required this.onSetFavorite,
  });

  final List<Map<String, dynamic>> courses;
  final Set<String> favoriteCodes;
  final void Function(String code, bool isFav, {bool showSnack}) onSetFavorite;

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  final _searchCtrl = TextEditingController();
  bool _isOpeningDetail = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  int _columnsFor(double width) {
    if (width < 600) return 1;
    if (width < 920) return 2;
    return 3;
  }

  Future<void> _openCourseDetail(Map<String, dynamic> course) async {
    if (_isOpeningDetail) return;
    _isOpeningDetail = true;
    try {
      final code = course['code'] as String;
      final currentFav = widget.favoriteCodes.contains(code);
      final result = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => CourseDetailPage(
            course: course,
            isInitiallyFavorite: currentFav,
          ),
        ),
      );
      if (!mounted) return;
      if (result != null && result != currentFav) {
        widget.onSetFavorite(code, result, showSnack: true);
      }
    } finally {
      _isOpeningDetail = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchCtrl.text.trim().toLowerCase();
    final filtered = widget.courses.where((course) {
      if (query.isEmpty) return true;
      final title = (course['title'] as String? ?? '').toLowerCase();
      final code = (course['code'] as String? ?? '').toLowerCase();
      final category = (course['category'] as String? ?? '').toLowerCase();
      return title.contains(query) ||
          code.contains(query) ||
          category.contains(query);
    }).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = _columnsFor(constraints.maxWidth);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      '$studentLabel • Daftar Course',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Chip(label: Text('$cols kolom')),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _searchCtrl,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search courses...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(
                        child: Text('Course tidak ditemukan untuk pencarian ini.'),
                      )
                    : cols == 1
                        ? ListView.separated(
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final course = filtered[index];
                              final code = course['code'] as String;
                              return CourseCard(
                                course: course,
                                isFavorite: widget.favoriteCodes.contains(code),
                                onTap: () => _openCourseDetail(course),
                                onToggleFavorite: () => widget.onSetFavorite(
                                  code,
                                  !widget.favoriteCodes.contains(code),
                                  showSnack: true,
                                ),
                                onLongPress: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '$code: ${course['description']}',
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                              );
                            },
                          )
                        : GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: cols,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              mainAxisExtent: 152,
                            ),
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final course = filtered[index];
                              final code = course['code'] as String;
                              return CourseCard(
                                course: course,
                                isFavorite: widget.favoriteCodes.contains(code),
                                onTap: () => _openCourseDetail(course),
                                onToggleFavorite: () => widget.onSetFavorite(
                                  code,
                                  !widget.favoriteCodes.contains(code),
                                  showSnack: true,
                                ),
                                onLongPress: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '$code: ${course['description']}',
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
