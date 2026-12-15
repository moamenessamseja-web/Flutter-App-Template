import 'package:app_template/app.dart';
import 'package:app_template/data/language_controller.dart';
import 'package:app_template/data/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'switching languages while mounted updates text and direction immediately',
    (tester) async {
      final controller = LanguageController(storage: MemoryStorage());
      addTearDown(controller.dispose);
      await controller.load();
      await tester.pumpWidget(App(languageController: controller));
      await tester.pumpAndSettle();
      expect(find.text('مرحبًا'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('language-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('الإنجليزية').last);
      await tester.pumpAndSettle();

      expect(find.text('Hello'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text('Hello'))),
        TextDirection.ltr,
      );

      await tester.tap(find.byKey(const ValueKey('language-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arabic').last);
      await tester.pumpAndSettle();

      expect(find.text('مرحبًا'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text('مرحبًا'))),
        TextDirection.rtl,
      );
    },
  );

  testWidgets(
    'a failed save keeps Arabic and displays an error',
    (tester) async {
      final controller = LanguageController(storage: _FailingWriteStorage());
      addTearDown(controller.dispose);
      await controller.load();
      await tester.pumpWidget(App(languageController: controller));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('language-selector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('الإنجليزية').last);
      await tester.pumpAndSettle();

      expect(find.text('مرحبًا'), findsOneWidget);
      expect(find.text('تعذر حفظ اللغة. حاول مرة أخرى.'), findsOneWidget);
    },
  );
}

class _FailingWriteStorage implements KeyValueStorage {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async =>
      throw StateError('write failed');
}
