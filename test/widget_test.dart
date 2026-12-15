import 'package:app_template/app.dart';
import 'package:app_template/data/language_controller.dart';
import 'package:app_template/data/storage.dart';
import 'package:app_template/domain/language.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('starts in Arabic with right-to-left direction', (tester) async {
    final controller = LanguageController(storage: MemoryStorage());
    addTearDown(controller.dispose);
    await controller.load();

    await tester.pumpWidget(App(languageController: controller));
    await tester.pumpAndSettle();

    expect(controller.language, AppLanguage.arabic);
    expect(find.text('مرحبًا'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('مرحبًا'))),
      TextDirection.rtl,
    );
  });
}
