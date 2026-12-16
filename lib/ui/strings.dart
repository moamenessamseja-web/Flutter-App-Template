import 'package:flutter/widgets.dart';

import '../domain/language.dart';

/// Localized app strings backed by one Arabic/English table.
class S {
  const S(this.locale);

  final Locale locale;

  static S of(BuildContext context) => Localizations.of<S>(context, S)!;

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  String _t(String key) {
    final language = AppLanguage.fromCode(locale.languageCode);
    return table[key]![language.isArabic ? 0 : 1];
  }

  String get appName => _t('appName');
  String get hello => _t('hello');
  String get language => _t('language');
  String get arabic => _t('arabic');
  String get english => _t('english');
  String get languageSaveFailed => _t('languageSaveFailed');

  /// key -> [Arabic, English]
  static const Map<String, List<String>> table = {
    'appName': ['تطبيق', 'App'],
    'hello': ['مرحبًا', 'Hello'],
    'language': ['اللغة', 'Language'],
    'arabic': ['العربية', 'Arabic'],
    'english': ['الإنجليزية', 'English'],
    'languageSaveFailed': [
      'تعذر حفظ اللغة. حاول مرة أخرى.',
      'Could not save language. Try again.',
    ],
  };
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'ar' || locale.languageCode == 'en';

  @override
  Future<S> load(Locale locale) async => S(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<S> old) => false;
}
