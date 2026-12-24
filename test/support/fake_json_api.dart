import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';

/// Answers from [answers] by "METHOD path"; a number there is a refusal.
class FakeJsonApi implements JsonApi {
  FakeJsonApi(this.answers, {this.token = 'tok'});

  final Map<String, Object> answers;
  final String? token;

  /// What was sent, reads left out.
  final List<(String, Map<String, dynamic>?)> writes = [];
  final List<Map<String, dynamic>?> queries = [];

  @override
  String? Function() get accessToken => () => token;

  @override
  Future<T> send<T>(
    String method,
    String path,
    T Function(Map<String, dynamic>) parse, {
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
  }) async {
    if (token == null) {
      throw const ApiFailure('Signed out.', statusCode: 401);
    }
    if (method == 'GET') {
      queries.add(query);
    } else {
      writes.add((path, body));
    }
    final answer = answers['$method $path'];
    if (answer is int) {
      throw ApiFailure('refused', statusCode: answer);
    }
    if (answer == null) {
      fail('unexpected call: $method $path');
    }
    return parse(answer as Map<String, dynamic>);
  }
}

Future<void> pumpPage(WidgetTester tester, Widget page, {double width = 420}) async {
  tester.view.physicalSize = Size(width, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp.router(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      routerConfig: GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => page)],
      ),
    ),
  );
  await tester.pumpAndSettle();
}
