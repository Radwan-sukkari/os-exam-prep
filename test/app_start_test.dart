import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:operating_systems/core/app/operating_system_app.dart';

void main() {
  testWidgets('a new student is asked to pick a course, in Arabic',
      (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    tester.view.physicalSize = const Size(375, 870);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(OperatingSystemApp());
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    final firstCourse = find.text('نظم تشغيل 1');
    expect(firstCourse, findsOneWidget);
    expect(find.text('نظم تشغيل 2'), findsOneWidget);
    expect(Directionality.of(tester.element(firstCourse)), TextDirection.rtl);
  });
}
