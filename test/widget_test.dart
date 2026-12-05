import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kababji_el_madina/main.dart';

void main() {
  testWidgets('Menu displays real restaurant items, address, phones, and decimal prices', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KababjiMenuApp());

    expect(find.text('كبابجي المدينة'), findsWidgets);
    expect(
      find.text('شارع العشرين - ناصية محمد عباس - أمام مسجد التقوى - عين شمس الشرقية'),
      findsWidgets,
    );
    expect(find.text('01281399990'), findsOneWidget);
    expect(find.text('01127907902'), findsOneWidget);
    expect(find.text('ريش'), findsOneWidget);
    expect(find.text('39.5 ج.م'), findsOneWidget);
    expect(find.text('مياة معدنية'), findsOneWidget);
    expect(find.text('كانز (بيبسي - سيفن - ميرندا)'), findsOneWidget);

    // Search filters menu items
    await tester.enterText(find.byType(TextField), '39.5');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'كلاوي');
    await tester.pump();

    expect(find.text('ساندوتش كبد وكلاوي'), findsOneWidget);
    expect(find.text('ريش'), findsNothing);

    // Add item to quick order calculator
    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pump();

    expect(find.text('عرض تفاصيل اختيارك'), findsOneWidget);
    expect(find.text('34.5 ج.م'), findsWidgets);
  });

  testWidgets('Menu renders cleanly across mobile, tablet, and desktop sizes', (
    WidgetTester tester,
  ) async {
    const viewports = [
      Size(360, 800),
      Size(768, 1024),
      Size(1280, 900),
    ];

    for (final size in viewports) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(const KababjiMenuApp());
      expect(find.text('كبابجي المدينة'), findsWidgets);
      expect(find.text('ريش'), findsOneWidget);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
