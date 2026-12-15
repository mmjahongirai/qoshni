import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/config/app_config.dart';
import 'package:qoshni/core/config/app_environment.dart';
import 'package:qoshni/features/auth/data/account_deletion_repository.dart';
import 'package:qoshni/features/auth/data/auth_credential_store.dart';
import 'package:qoshni/features/auth/data/auth_dtos.dart';
import 'package:qoshni/features/auth/domain/auth_failure.dart';
import 'package:qoshni/features/auth/domain/auth_repository.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';

const _config = AppConfig(
  environment: AppEnvironment.development,
  appName: 'test',
  apiBaseUrl: 'https://api.example.test',
  enableLogging: false,
  enableBusinessProfileSamples: false,
  enableBusinessOfferingSamples: false,
  enableRemoteSearchDiscovery: false,
);

SessionTokensDto _tokens(String suffix) => SessionTokensDto(
      tokenType: 'bearer',
      accessToken: 'access-$suffix',
      accessTokenExpiresAt: DateTime.utc(2026, 12, 15, 12, 15),
      refreshToken: 'refresh-$suffix',
      refreshTokenExpiresAt: DateTime.utc(2027, 1, 14),
      userId: '22222222-2222-2222-2222-222222222222',
      session: SessionViewDto(
        sessionId: '33333333-3333-3333-3333-333333333333',
        state: 'active',
        createdAt: DateTime.utc(2026, 12, 15, 12),
        expiresAt: DateTime.utc(2027, 1, 14),
        isCurrent: true,
      ),
    );

class _Repo implements AuthRepository {
  AuthFailure? refreshFailure;
  final List<String> refreshedWith = [];

  @override
  Future<SessionTokensDto> refreshSession(String refreshToken) async {
    refreshedWith.add(refreshToken);
    final failure = refreshFailure;
    if (failure != null) {
      throw failure;
    }
    return _tokens('restored');
  }

  @override
  Future<OtpChallengeCreatedDto> requestOtpChallenge(String phoneE164) async =>
      OtpChallengeCreatedDto(
        challengeId: 'c',
        expiresAt: DateTime.utc(2026, 12, 15, 12),
        codeLength: 6,
      );

  @override
  Future<SessionTokensDto> verifyOtpChallenge({
    required String challengeId,
    required String code,
  }) async =>
      _tokens('verified');

  @override
  Future<List<SessionViewDto>> listSessions(String accessToken) async => [];

  @override
  Future<void> revokeCurrentSession(String accessToken) async {}

  @override
  Future<void> revokeSession({
    required String accessToken,
    required String sessionId,
  }) async {}
}

class _Deletion implements AccountDeletionRepository {
  AccountDeletionError? refuseWith;
  final List<String> calledWith = [];

  @override
  Future<void> deleteAccount(String accessToken) async {
    calledWith.add(accessToken);
    final refusal = refuseWith;
    if (refusal != null) {
      throw AccountDeletionFailure(refusal);
    }
  }
}

Future<AuthController> _signedIn(
  _Repo repo,
  AuthCredentialStore store, {
  AccountDeletionRepository? deletion,
}) async {
  final controller = AuthController(
    repository: repo,
    credentialStore: store,
    config: _config,
    accountDeletion: deletion,
  );
  await controller.requestOtp('+998900000001');
  await controller.verifyOtp('123456');
  expect(controller.isSignedIn, isTrue);
  return controller;
}

void main() {
  group('restoreSession', () {
    test('signs back in with the saved refresh token', () async {
      final repo = _Repo();
      final store = InMemoryAuthCredentialStore();
      await store.writeRefreshToken('saved');
      final controller =
          AuthController(repository: repo, credentialStore: store, config: _config);

      await controller.restoreSession();

      expect(repo.refreshedWith, ['saved']);
      expect(controller.status, AuthStatus.signedIn);
      expect(controller.accessToken, 'access-restored');
      expect(await store.readRefreshToken(), 'refresh-restored');
      expect(controller.restoring, isFalse);
    });

    test('without a saved token stays guest and calls nothing', () async {
      final repo = _Repo();
      final controller = AuthController(
        repository: repo,
        credentialStore: InMemoryAuthCredentialStore(),
        config: _config,
      );

      await controller.restoreSession();

      expect(repo.refreshedWith, isEmpty);
      expect(controller.status, AuthStatus.guest);
    });

    test('a rejected token is forgotten and the user stays guest', () async {
      final repo = _Repo()
        ..refreshFailure = const AuthFailure(
          code: AuthErrorCode.sessionInvalid,
          message: 'invalid',
        );
      final store = InMemoryAuthCredentialStore();
      await store.writeRefreshToken('revoked');
      final controller =
          AuthController(repository: repo, credentialStore: store, config: _config);

      await controller.restoreSession();

      expect(controller.status, AuthStatus.guest);
      expect(controller.accessToken, isNull);
      expect(await store.readRefreshToken(), isNull);
    });

    test('a network failure keeps the token for the next start', () async {
      final repo = _Repo()
        ..refreshFailure = const AuthFailure(
          code: AuthErrorCode.network,
          message: 'offline',
        );
      final store = InMemoryAuthCredentialStore();
      await store.writeRefreshToken('saved');
      final controller =
          AuthController(repository: repo, credentialStore: store, config: _config);

      await controller.restoreSession();

      expect(controller.status, AuthStatus.guest);
      expect(await store.readRefreshToken(), 'saved');
    });

    test('does nothing when the API is not configured', () async {
      final repo = _Repo();
      final store = InMemoryAuthCredentialStore();
      await store.writeRefreshToken('saved');
      final controller = AuthController(
        repository: repo,
        credentialStore: store,
        config: AppConfig.forEnvironment(AppEnvironment.development),
      );

      await controller.restoreSession();

      expect(repo.refreshedWith, isEmpty);
    });
  });

  group('deleteAccount', () {
    test('deletes on the server, then forgets the session', () async {
      final deletion = _Deletion();
      final store = InMemoryAuthCredentialStore();
      final controller = await _signedIn(_Repo(), store, deletion: deletion);

      await controller.deleteAccount();

      expect(deletion.calledWith, ['access-verified']);
      expect(controller.status, AuthStatus.guest);
      expect(controller.accessToken, isNull);
      expect(await store.readRefreshToken(), isNull);
    });

    test('a refusal keeps the session and reports why', () async {
      final deletion = _Deletion()..refuseWith = AccountDeletionError.ownsBusiness;
      final store = InMemoryAuthCredentialStore();
      final controller = await _signedIn(_Repo(), store, deletion: deletion);

      await expectLater(
        controller.deleteAccount(),
        throwsA(
          isA<AccountDeletionFailure>().having(
            (f) => f.error,
            'error',
            AccountDeletionError.ownsBusiness,
          ),
        ),
      );
      expect(controller.isSignedIn, isTrue);
      expect(await store.readRefreshToken(), 'refresh-verified');
      expect(controller.busy, isFalse);
    });

    test('signed out cannot delete', () async {
      final controller = AuthController(
        repository: _Repo(),
        credentialStore: InMemoryAuthCredentialStore(),
        config: _config,
        accountDeletion: _Deletion(),
      );

      await expectLater(
        controller.deleteAccount(),
        throwsA(isA<AccountDeletionFailure>()),
      );
    });
  });

  group('SecureAuthCredentialStore', () {
    test('persists across instances and clears', () async {
      FlutterSecureStorage.setMockInitialValues({});
      final first = SecureAuthCredentialStore();
      await first.writeRefreshToken('kept');

      final second = SecureAuthCredentialStore();
      expect(await second.readRefreshToken(), 'kept');

      await second.clear();
      expect(await SecureAuthCredentialStore().readRefreshToken(), isNull);
    });

    test('reads a token saved before this run', () async {
      FlutterSecureStorage.setMockInitialValues({
        'qoshni.auth.refresh_token': 'earlier',
      });

      expect(await SecureAuthCredentialStore().readRefreshToken(), 'earlier');
    });
  });
}
