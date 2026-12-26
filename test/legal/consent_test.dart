import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/auth/data/auth_credential_store.dart';
import 'package:qoshni/features/auth/data/auth_dtos.dart';
import 'package:qoshni/features/auth/domain/auth_repository.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/legal/consent.dart';

import '../support/fake_json_api.dart';

const _version = '2027-01-15';

class _AuthRepository implements AuthRepository {
  @override
  Future<OtpChallengeCreatedDto> requestOtpChallenge(String phoneE164) async =>
      OtpChallengeCreatedDto(
        challengeId: 'c',
        expiresAt: DateTime.utc(2027),
        codeLength: 6,
      );

  @override
  Future<SessionTokensDto> verifyOtpChallenge({
    required String challengeId,
    required String code,
  }) async =>
      SessionTokensDto(
        tokenType: 'bearer',
        accessToken: 'access',
        accessTokenExpiresAt: DateTime.utc(2027),
        refreshToken: 'refresh',
        refreshTokenExpiresAt: DateTime.utc(2027),
        userId: 'user',
        session: SessionViewDto(
          sessionId: 'session',
          state: 'active',
          createdAt: DateTime.utc(2027),
          expiresAt: DateTime.utc(2027),
          isCurrent: true,
        ),
      );

  @override
  Future<void> revokeCurrentSession(String accessToken) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Map<String, Object?> _status({String? version = _version, bool accepted = false}) =>
    {'required_version': version, 'accepted': accepted};

Future<ConsentController> _open(WidgetTester tester, FakeJsonApi api) async {
  FlutterSecureStorage.setMockInitialValues({});
  final auth = AuthController(
    repository: _AuthRepository(),
    credentialStore: SecureAuthCredentialStore(),
    config: const AppConfig(
      environment: AppEnvironment.development,
      appName: 'test',
      apiBaseUrl: 'https://api.example.test',
      enableLogging: false,
    ),
  );
  final consent = ConsentController(api: api, auth: auth, version: _version);
  addTearDown(consent.dispose);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const Scaffold(body: Text('Home')),
        routes: [
          GoRoute(
            path: 'cart',
            builder: (_, _) => const Scaffold(body: Text('Cart')),
          ),
        ],
      ),
    ],
    initialLocation: '/cart',
  );
  tester.view.physicalSize = const Size(420, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp.router(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      routerConfig: router,
      builder: (_, child) => ConsentGate(
        controller: consent,
        backButton: router.backButtonDispatcher,
        child: child!,
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(find.text('Cart'), findsOneWidget); // Guests are never asked.
  await auth.requestOtp('+998900000001');
  await auth.verifyOtp('123456');
  await tester.pumpAndSettle();
  return consent;
}

void main() {
  testWidgets('agreeing sends the version and returns to the same page',
      (tester) async {
    final api = FakeJsonApi({
      'GET me/consents': _status(),
      'POST me/consents': _status(accepted: true),
    });
    await _open(tester, api);
    expect(find.text('Please read our terms'), findsOneWidget);
    expect(find.text('Cart'), findsNothing);

    await tester.tap(find.text('I agree'));
    await tester.pumpAndSettle();
    expect(api.writes.single.$1, 'me/consents');
    expect(api.writes.single.$2, {'version': _version, 'language': 'en'});
    expect(find.text('Cart'), findsOneWidget);

    // The system back button works in the app again.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('the texts open and back does not skip the question',
      (tester) async {
    await _open(tester, FakeJsonApi({'GET me/consents': _status()}));
    for (final useSystemBack in [false, true]) {
      await tester.tap(find.text('Privacy policy'));
      await tester.pumpAndSettle();
      expect(find.byType(BackButton), findsOneWidget);
      useSystemBack
          ? await tester.binding.handlePopRoute()
          : await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('I agree'), findsOneWidget);
    }
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('I agree'), findsOneWidget);
  });

  testWidgets('not agreeing signs out', (tester) async {
    final consent =
        await _open(tester, FakeJsonApi({'GET me/consents': _status()}));
    expect(find.text('Delete account'), findsOneWidget);
    await tester.tap(find.text('I do not agree, sign out'));
    await tester.pumpAndSettle();
    expect(consent.auth.isSignedIn, isFalse);
    expect(find.text('Cart'), findsOneWidget);
  });

  testWidgets('a failed save says so and can be repeated', (tester) async {
    final answers = <String, Object>{
      'GET me/consents': _status(),
      'POST me/consents': 503,
    };
    await _open(tester, FakeJsonApi(answers));
    await tester.tap(find.text('I agree'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Not saved'), findsOneWidget);
    answers['POST me/consents'] = _status(accepted: true);
    await tester.tap(find.text('I agree'));
    await tester.pumpAndSettle();
    expect(find.text('Cart'), findsOneWidget);
  });

  for (final (reason, answer) in <(String, Object)>[
    ('nobody is asked yet', _status(version: null)),
    ('the server wants other texts', _status(version: '2027-06-01')),
    ('already agreed', _status(accepted: true)),
    ('the server does not know the question', 404),
  ]) {
    testWidgets('no question when $reason', (tester) async {
      await _open(tester, FakeJsonApi({'GET me/consents': answer}));
      expect(find.text('Cart'), findsOneWidget);
    });
  }
}
