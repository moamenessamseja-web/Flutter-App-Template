import 'package:flutter/foundation.dart';

import '../domain/language.dart';
import 'storage.dart';

/// Owns the app's selected language and publishes changes to listening widgets.
class LanguageController extends ChangeNotifier {
  LanguageController({
    required KeyValueStorage storage,
    AppLanguage initialLanguage = AppLanguage.arabic,
  })  : _storage = storage,
        _initialLanguage = initialLanguage,
        _language = initialLanguage;

  static const String storageKey = 'app.language';

  final KeyValueStorage _storage;
  final AppLanguage _initialLanguage;
  AppLanguage _language;

  AppLanguage get language => _language;

  /// Restore the app-owned preference. Invalid or unreadable values fall back
  /// to the constructor's initial language (Arabic by default).
  Future<void> load() async {
    var restored = _initialLanguage;
    try {
      final code = await _storage.read(storageKey);
      restored = AppLanguage.fromCode(code, fallback: _initialLanguage);
    } catch (_) {
      // Keep the in-memory default if the platform store is unavailable.
    }

    if (restored != _language) {
      _language = restored;
      notifyListeners();
    }
  }

  /// Persist first; a failed write must not change the active UI language.
  Future<void> setLanguage(AppLanguage language) async {
    if (language == _language) return;

    await _storage.write(storageKey, language.code);
    _language = language;
    notifyListeners();
  }
}
