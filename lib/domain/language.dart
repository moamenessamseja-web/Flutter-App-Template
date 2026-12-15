/// The supported language choices owned by this application.
///
/// This is deliberately pure Dart: it never changes the operating-system or
/// another application's language setting.
enum AppLanguage {
  arabic('ar'),
  english('en');

  const AppLanguage(this.code);

  /// Stable persisted language code.
  final String code;

  bool get isArabic => this == AppLanguage.arabic;

  /// Resolve a stored or requested language code, defaulting to Arabic.
  static AppLanguage fromCode(
    String? code, {
    AppLanguage fallback = AppLanguage.arabic,
  }) {
    final normalized =
        code?.trim().toLowerCase().split(RegExp(r'[-_]')).first;
    switch (normalized) {
      case 'ar':
        return AppLanguage.arabic;
      case 'en':
        return AppLanguage.english;
      default:
        return fallback;
    }
  }
}
