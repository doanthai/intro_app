// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:org_app/main.dart';

void main() {
  testWidgets('Navigation and localization toggles behave as expected',
      (tester) async {
    await tester.pumpWidget(
      const OrgUniformApp(
        firestore: null,
        initError: null,
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Đồng phục cao cấp cho mọi tổ chức'), findsOneWidget);

    await tester.tap(find.text('Dịch vụ'));
    await tester.pumpAndSettle();

    expect(find.text('Đồng phục công ty'), findsWidgets);

    await tester.tap(find.text('Giới thiệu'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('High-end uniforms for every team'), findsOneWidget);
  });
}
