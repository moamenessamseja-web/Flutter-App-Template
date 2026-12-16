import 'dart:io';

import 'package:app_template/ui/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _arabicLetter = RegExp(r'[\u0600-\u06FF]');

void main() {
  test(
    'every key has non-empty Arabic and English text in the right script',
    () {
      for (final entry in S.table.entries) {
        expect(entry.value.length, equals(2));
        expect(_arabicLetter.hasMatch(entry.value[0]), isTrue);
        expect(entry.value[1].trim().isNotEmpty, isTrue);
        expect(_arabicLetter.hasMatch(entry.value[1]), isFalse);
      }
    },
  );

  test('localized getters follow their Locale', () {
    expect(S(const Locale('ar')).hello, equals('مرحبًا'));
    expect(S(const Locale('en')).hello, equals('Hello'));
  });

  test('getter keys and table keys cover each other', () {
    final src = File('lib/ui/strings.dart').readAsStringSync();
    final keys = RegExp(r"_t\('([^']+)'\)")
        .allMatches(src)
        .map((match) => match.group(1)!)
        .toSet();
    expect(keys, isNotEmpty);
    for (final key in keys) {
      expect(S.table.containsKey(key), isTrue,
          reason: 'getter key missing from table: $key');
    }
    for (final key in S.table.keys) {
      expect(keys.contains(key), isTrue,
          reason: 'table key without a getter: $key');
    }
  });
}
