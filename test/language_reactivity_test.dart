import 'package:app_template/app.dart';
import 'package:app_template/domain/language.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'changing language while mounted updates text and text direction',
    (tester) async {
      AppLanguage.code = 'ar';
      await tester.pumpWidget(const App());
      expect(find.text('مرحبًا'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text('مرحبًا'))),
        TextDirection.rtl,
      );

      AppLanguage.code = 'en';
      await tester.pump();

      expect(find.text('Hello'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text('Hello'))),
        TextDirection.ltr,
      );
    },
  );
}
