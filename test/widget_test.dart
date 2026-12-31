import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:course_explorer/core/student_identity.dart';
import 'package:course_explorer/main.dart';

void main() {
  testWidgets('Course Explorer displays student identity and adapts navigation',
      (WidgetTester tester) async {
    // Compact layout (< 840 px) -> NavigationBar
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(412, 860);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const CourseExplorerApp());
    await tester.pumpAndSettle();

    expect(find.text('Course Explorer'), findsOneWidget);
    expect(find.textContaining(studentId), findsWidgets);
    expect(find.textContaining(studentName), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    // Expanded layout (>= 840 px) -> NavigationRail
    tester.view.physicalSize = const Size(1200, 760);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Profile feedback form validates minimum comment length',
      (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(412, 860);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const CourseExplorerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(2), 'ok');
    await tester.ensureVisible(find.text('Kirim Feedback'));
    await tester.tap(find.text('Kirim Feedback'));
    await tester.pumpAndSettle();

    expect(find.text('Minimal 5 karakter'), findsOneWidget);
  });
}
