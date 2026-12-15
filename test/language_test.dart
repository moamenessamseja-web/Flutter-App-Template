import 'package:app_template/domain/language.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Arabic and English expose stable locale codes', () {
    expect(AppLanguage.arabic.code, equals('ar'));
    expect(AppLanguage.english.code, equals('en'));
  });

  test('stored locale codes restore the matching language', () {
    expect(AppLanguage.fromCode('ar'), equals(AppLanguage.arabic));
    expect(AppLanguage.fromCode('en'), equals(AppLanguage.english));
  });

  test('missing or unsupported locale codes fall back to Arabic', () {
    expect(AppLanguage.fromCode(null), equals(AppLanguage.arabic));
    expect(AppLanguage.fromCode('fr'), equals(AppLanguage.arabic));
  });

  test('a caller can explicitly choose a fallback for unsupported codes', () {
    expect(
      AppLanguage.fromCode('fr', fallback: AppLanguage.english),
      equals(AppLanguage.english),
    );
  });
}
