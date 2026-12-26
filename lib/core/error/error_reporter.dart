import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:qoshni/core/error/exceptions.dart';
import 'package:sentry/sentry.dart';

/// Sends app crashes to Sentry: where the code broke, never whose data it was showing.
///
/// Uses the client alone, without the package's automatic collection (page address,
/// requests, device). Without an address nothing is sent.
class ErrorReporter {
  ErrorReporter({
    required String environment,
    String dsn = const String.fromEnvironment('QOSHNI_SENTRY_DSN'),
    String release = const String.fromEnvironment('QOSHNI_RELEASE'),
    @visibleForTesting Transport? transport,
  }) : _client = dsn.isEmpty
            ? null
            : _createClient(environment, dsn, release, transport);

  /// A crash that repeats on every frame must not use up the monthly allowance.
  static const int maxReports = 10;

  final SentryClient? _client;
  final Set<String> _sent = {};

  static SentryClient _createClient(
    String environment,
    String dsn,
    String release,
    Transport? transport,
  ) {
    final options = SentryOptions(dsn: dsn)
      ..environment = environment
      ..release = release.isEmpty ? null : release
      ..httpClient = http.Client()
      ..sendClientReports = false
      ..beforeSend = (event, _) {
        for (final exception in event.exceptions ?? const <SentryException>[]) {
          exception.value = withoutPersonalData(exception.value);
        }
        return event;
      };
    if (transport != null) options.transport = transport;
    return SentryClient(options);
  }

  Future<void> report(Object error, StackTrace? stackTrace) async {
    final client = _client;
    // Lost connections and refused requests are normal; the server reports its own crashes.
    if (client == null || error is DioException || error is AppException) return;
    final place = '${error.runtimeType} ${'$stackTrace'.split('\n').take(3).join()}';
    if (_sent.length >= maxReports || !_sent.add(place)) return;
    try {
      await client.captureEvent(
        SentryEvent(throwable: error),
        stackTrace: stackTrace,
      );
    } on Object {
      // Reporting must never cause an error of its own.
    }
  }

  /// First line only, without digits or quoted text: those can be a phone number or input.
  @visibleForTesting
  static String? withoutPersonalData(String? text) {
    if (text == null) return null;
    final line = text
        .split('\n')
        .first
        .replaceAll(RegExp('"[^"]*"?'), '"…"')
        .replaceAll(RegExp(r'\d'), '#');
    return line.length > 200 ? line.substring(0, 200) : line;
  }
}
