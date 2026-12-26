import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/error/error_reporter.dart';
import 'package:qoshni/core/error/exceptions.dart';
import 'package:sentry/sentry.dart';

class _Sent implements Transport {
  final List<String> envelopes = [];

  @override
  Future<SentryId?> send(SentryEnvelope envelope) async {
    final bytes = await envelope
        .envelopeStream(SentryOptions(dsn: _dsn))
        .expand((part) => part)
        .toList();
    envelopes.add(utf8.decode(bytes));
    return SentryId.newId();
  }
}

const _dsn = 'https://public@o1.ingest.example.com/1';

void main() {
  late _Sent sent;
  late ErrorReporter reporter;

  setUp(() {
    sent = _Sent();
    reporter = ErrorReporter(
      environment: 'production',
      dsn: _dsn,
      release: 'abc123',
      transport: sent,
    );
  });

  test('a report says where, not whose', () async {
    await reporter.report(
      StateError('No shop for +998901234567 "Aziza"\nChilonzor 5'),
      StackTrace.current,
    );

    final text = sent.envelopes.single;
    expect(text, contains('StateError'));
    expect(text, contains('No shop for'));
    expect(text, contains('error_reporter_test.dart'));
    expect(text, contains('abc123'));
    for (final private in ['998901234567', 'Aziza', 'Chilonzor']) {
      expect(text, isNot(contains(private)));
    }
  });

  test('connection failures and repeats are not sent', () async {
    await reporter.report(const NetworkException(), StackTrace.current);
    expect(sent.envelopes, isEmpty);

    final place = StackTrace.current;
    await reporter.report(StateError('same'), place);
    await reporter.report(StateError('same'), place);
    expect(sent.envelopes, hasLength(1));
  });

  test('one run sends a limited number of reports', () async {
    for (var i = 0; i < 20; i++) {
      await reporter.report(StateError('x'), StackTrace.fromString('#0 f$i (a.dart:1:1)'));
    }
    expect(sent.envelopes, hasLength(ErrorReporter.maxReports));
  });

  test('a missing or wrong address is harmless', () async {
    for (final dsn in ['', 'not an address']) {
      await ErrorReporter(environment: 'production', dsn: dsn)
          .report(StateError('x'), StackTrace.current);
    }
  });
}
