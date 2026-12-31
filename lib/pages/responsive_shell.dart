import 'package:flutter/material.dart';
import '../core/student_identity.dart';
import '../data/course_data.dart';
import 'courses_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class ResponsiveShell extends StatefulWidget {
  const ResponsiveShell({super.key, this.initialIndex = 1});

  final int initialIndex;

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  late int _selectedIndex = widget.initialIndex;
  final Set<String> _favoriteCodes = {'MOB04'};

  void _setFavorite(String code, bool isFav, {bool showSnack = false}) {
    setState(() {
      if (isFav) {
        _favoriteCodes.add(code);
      } else {
        _favoriteCodes.remove(code);
      }
    });
    if (showSnack) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFav
                ? '$code ditambahkan ke favorite'
                : '$code dihapus dari favorite',
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = initialCourses
        .where((c) => (c['status'] as String?) == 'active')
        .length;

    final pages = [
      HomePage(
        totalCourses: initialCourses.length,
        activeCourses: activeCount,
        favoriteCount: _favoriteCodes.length,
        onExploreCourses: () => setState(() => _selectedIndex = 1),
      ),
      CoursesPage(
        courses: initialCourses,
        favoriteCodes: _favoriteCodes,
        onSetFavorite: _setFavorite,
      ),
      const ProfilePage(),
    ];

    final scheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 840;
        final appBar = AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Course Explorer'),
              Text(
                studentLabel,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          backgroundColor: scheme.primary,
          foregroundColor: Colors.white,
        );

        if (!isExpanded) {
          return Scaffold(
            appBar: appBar,
            body: SafeArea(child: pages[_selectedIndex]),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school),
                  label: 'Courses',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: appBar,
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                labelType: NavigationRailLabelType.all,
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: Text('Home'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.school_outlined),
                    selectedIcon: Icon(Icons.school),
                    label: Text('Courses'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: Text('Profile'),
                  ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: pages[_selectedIndex]),
            ],
          ),
        );
      },
    );
  }
}
