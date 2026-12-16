import 'package:app_template/data/language_controller.dart';
import 'package:app_template/data/storage.dart';
import 'package:app_template/domain/language.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('load restores a saved English preference', () async {
    final storage = MemoryStorage()..values['app.language'] = 'en';
    final controller = LanguageController(storage: storage);
    addTearDown(controller.dispose);

    await controller.load();

    expect(controller.language, AppLanguage.english);
  });

  test('invalid preference falls back to Arabic', () async {
    final storage = MemoryStorage()..values['app.language'] = 'fr';
    final controller = LanguageController(storage: storage);
    addTearDown(controller.dispose);

    await controller.load();

    expect(controller.language, AppLanguage.arabic);
  });

  test('read failure keeps the default Arabic preference', () async {
    final controller = LanguageController(storage: _FailingReadStorage());
    addTearDown(controller.dispose);

    await controller.load();

    expect(controller.language, AppLanguage.arabic);
  });

  test(
    'successful selection is persisted before listeners are notified',
    () async {
      final storage = MemoryStorage();
      final controller = LanguageController(storage: storage);
      addTearDown(controller.dispose);
      String? storedWhenNotified;
      controller.addListener(
        () => storedWhenNotified = storage.values['app.language'],
      );

      await controller.setLanguage(AppLanguage.english);

      expect(storage.values['app.language'], 'en');
      expect(storedWhenNotified, 'en');
      expect(controller.language, AppLanguage.english);
    },
  );

  test(
    'write failure leaves the active language unchanged and notifies nobody',
    () async {
      final controller = LanguageController(storage: _FailingWriteStorage());
      addTearDown(controller.dispose);
      var notifications = 0;
      controller.addListener(() => notifications++);

      await expectLater(
        controller.setLanguage(AppLanguage.english),
        throwsA(isA<StateError>()),
      );

      expect(controller.language, AppLanguage.arabic);
      expect(notifications, 0);
    },
  );

  test('a new controller restores the choice from the same storage', () async {
    final storage = MemoryStorage();
    final first = LanguageController(storage: storage);
    await first.setLanguage(AppLanguage.english);
    first.dispose();

    final restarted = LanguageController(storage: storage);
    addTearDown(restarted.dispose);
    await restarted.load();

    expect(restarted.language, AppLanguage.english);
  });
}

class _FailingReadStorage implements KeyValueStorage {
  @override
  Future<String?> read(String key) async => throw StateError('read failed');

  @override
  Future<void> write(String key, String value) async {}
}

class _FailingWriteStorage implements KeyValueStorage {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async =>
      throw StateError('write failed');
}
