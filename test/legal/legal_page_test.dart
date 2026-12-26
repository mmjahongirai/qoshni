import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/legal/legal_page.dart';

import '../../tool/legal_html.dart';
import '../support/fake_json_api.dart';

void main() {
  final languages = [
    for (final locale in AppLocalizations.supportedLocales) locale.languageCode,
  ];

  test('every document exists in every language with the same parts', () {
    for (final document in ['privacy', 'terms', 'business', 'delete_account']) {
      final shapes = {
        for (final language in languages)
          [
            for (final line
                in File('assets/legal/${document}_$language.md').readAsLinesSync())
              if (line.isNotEmpty) RegExp('^(#+|-|>)? ?').stringMatch(line),
          ].join('|'),
      };
      expect(shapes, hasLength(1), reason: document);
    }
  });

  // Nobody may be asked to agree to a draft, and approved texts need a date.
  test('the version is set once the texts are no longer drafts', () {
    final texts = [
      for (final document in LegalDocument.values)
        for (final language in languages)
          File(document.asset(language)).readAsStringSync(),
    ];
    final drafts = texts.where((text) => text.contains('\n> '));
    expect(drafts, legalTextVersion.isEmpty ? hasLength(texts.length) : isEmpty);
    expect(legalTextVersion, matches(RegExp(r'^(\d{4}-\d{2}-\d{2})?$')));
  });

  test('the web page escapes text and closes its lists', () {
    final html = legalHtml('terms_en', '# A & B\n\n> Draft\n\n- one\n- <two>\n\nEnd');
    expect(html, contains('<title>A &amp; B — QO\'SHNI</title>'));
    expect(html, contains('<p class="note">Draft</p>'));
    expect(html, contains('<ul>\n<li>one</li>\n<li>&lt;two&gt;</li>\n</ul>\n<p>End</p>'));
    expect(html, contains('<a href="terms_uz.html">'));
    expect(html, isNot(contains('<a href="terms_en.html">')));
  });

  testWidgets('buyers are not shown the terms for shops', (tester) async {
    await pumpPage(tester, const Material(child: LegalLinks()));
    expect(find.text('Terms of use'), findsOneWidget);
    expect(find.text('Privacy policy'), findsOneWidget);
    expect(find.text('Terms for shops'), findsNothing);
  });

  for (final document in LegalDocument.values) {
    testWidgets('${document.name} opens in the app', (tester) async {
      await tester.runAsync(() async {
        await pumpPage(tester, LegalPage(document: document));
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pumpAndSettle();
      expect(find.textContaining('Draft, 26 December 2026'), findsOneWidget);
      expect(find.text('Changes'), findsOneWidget);
      expect(find.byType(BackButton), findsOneWidget);
    });
  }
}
