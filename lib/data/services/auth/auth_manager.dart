import 'dart:convert';

import 'package:le_mans_rollers_live_app/config/shared_preferences_keys.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Authentication states of the application.
enum AuthStatus { unknown, authenticated, unauthenticated }

/// Provides the [AuthManager] holding the authentication state of the whole application.
final authNotifierProvider = NotifierProvider<AuthManager, AuthStatus>(
  AuthManager.new,
);

/// Holds the token (JWT) of the signed in user and exposes the authentication state.
///
/// Signing in is optional: the application is fully usable while unauthenticated.
class AuthManager extends Notifier<AuthStatus> {
  String? _jwt;

  @override
  AuthStatus build() {
    _restoreSession();
    return AuthStatus.unknown;
  }

  /// Token of the signed in user, null when nobody is signed in.
  String? get getJwt => _jwt;

  /// Email of the signed in user, null when nobody is signed in.
  String? get getEmail => _readJwtPayload()?['email'] as String?;

  /// Tells whether a user is signed in with a token that is still valid.
  bool get isAuthenticated {
    return state == AuthStatus.authenticated && _isJwtValid;
  }

  /// Stores the token received after a successful sign-in.
  Future<void> setAuthenticated(String jwt) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(SharedPreferencesKeys.jwtToken, jwt);

    _jwt = jwt;
    state = AuthStatus.authenticated;
  }

  /// Forgets the token: the user is signed out of this device.
  Future<void> logout() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(SharedPreferencesKeys.jwtToken);

    _jwt = null;
    state = AuthStatus.unauthenticated;
  }

  /// Reads the token stored on the device by a previous session.
  Future<void> _restoreSession() async {
    final preferences = await SharedPreferences.getInstance();
    _jwt = preferences.getString(SharedPreferencesKeys.jwtToken);

    state = _isJwtValid ? AuthStatus.authenticated : AuthStatus.unauthenticated;
  }

  bool get _isJwtValid {
    final expiration = _readJwtPayload()?['exp'];
    if (expiration is! int) {
      return false;
    }

    final nowInSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return expiration > nowInSeconds;
  }

  /// Decodes the payload of the token, null when there is no token or it is malformed.
  Map<String, dynamic>? _readJwtPayload() {
    final parts = _jwt?.split('.');
    if (parts == null || parts.length != 3) {
      return null;
    }

    try {
      final payload = utf8.decode(
        base64Url.decode(base64Url.normalize(parts[1])),
      );
      return jsonDecode(payload) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }
}
