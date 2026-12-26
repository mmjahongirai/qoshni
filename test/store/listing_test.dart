import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Google Play and App Store limits, in characters.
const _limits = {
  'Name': 30,
  'Subtitle': 30,
  'Short description': 80,
  'Promotional text': 170,
  'Keywords': 100,
  'Full description': 4000,
};

Map<String, String> _sections(String language) {
  final text = File('store/listing/$language.md')
      .readAsStringSync()
      .replaceAll('\r\n', '\n');
  return {
    for (final part in text.split(RegExp('^## ', multiLine: true)).skip(1))
      part.substring(0, part.indexOf('\n')): part
          .substring(part.indexOf('\n'))
          .trim(),
  };
}

void main() {
  for (final language in ['uz', 'ru', 'en']) {
    test('the $language store texts fit the limits', () {
      final sections = _sections(language);
      expect(sections.keys, _limits.keys);
      for (final MapEntry(:key, :value) in sections.entries) {
        expect(value, isNotEmpty, reason: key);
        expect(value.length, lessThanOrEqualTo(_limits[key]!), reason: key);
      }
      // Apple counts keywords in bytes: a Cyrillic letter takes two.
      expect(utf8.encode(sections['Keywords']!).length, lessThanOrEqualTo(100));
    });
  }
}
