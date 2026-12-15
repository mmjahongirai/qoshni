import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Stores the refresh token outside widgets. The short-lived access token is
/// never stored; it lives only in [AuthController] memory.
abstract class AuthCredentialStore {
  Future<String?> readRefreshToken();
  Future<void> writeRefreshToken(String? token);
  Future<void> clear();
}

/// Used in tests and as a fallback; forgets everything on restart.
class InMemoryAuthCredentialStore implements AuthCredentialStore {
  String? _refreshToken;

  @override
  Future<void> clear() async {
    _refreshToken = null;
  }

  @override
  Future<String?> readRefreshToken() async => _refreshToken;

  @override
  Future<void> writeRefreshToken(String? token) async {
    _refreshToken = token;
  }
}

/// Keeps the refresh token across app restarts.
///
/// * iOS / macOS: Keychain, readable only after the first unlock and never
///   synced to other devices.
/// * Android: Keystore-backed encrypted storage.
/// * Web: browser **session** storage (encrypted by the plugin), so a page
///   reload keeps the user signed in but closing the tab signs them out.
///   Anything in the page can read browser storage, so the web build must not
///   run third-party scripts; long-lived web sessions wait for an httpOnly
///   cookie flow on the backend.
///
/// Storage errors never break sign-in: the token is still kept in memory for
/// this run, and a failed read counts as "no saved session".
class SecureAuthCredentialStore implements AuthCredentialStore {
  SecureAuthCredentialStore({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
              mOptions: MacOsOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
              webOptions: WebOptions(useSessionStorage: true),
            );

  static const _refreshTokenKey = 'qoshni.auth.refresh_token';

  final FlutterSecureStorage _storage;
  String? _memory;

  @override
  Future<String?> readRefreshToken() async {
    if (_memory != null) {
      return _memory;
    }
    try {
      _memory = await _storage.read(key: _refreshTokenKey);
    } on Object catch (error) {
      debugPrint('Secure storage read failed: ${error.runtimeType}');
      return null;
    }
    return _memory;
  }

  @override
  Future<void> writeRefreshToken(String? token) async {
    _memory = token;
    try {
      if (token == null || token.isEmpty) {
        await _storage.delete(key: _refreshTokenKey);
      } else {
        await _storage.write(key: _refreshTokenKey, value: token);
      }
    } on Object catch (error) {
      debugPrint('Secure storage write failed: ${error.runtimeType}');
    }
  }

  @override
  Future<void> clear() => writeRefreshToken(null);
}
