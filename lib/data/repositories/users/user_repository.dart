import 'package:le_mans_rollers_live_app/data/repositories/users/user_repository_impl.dart';
import 'package:le_mans_rollers_live_app/data/repositories/users/user_repository_remote.dart';
import 'package:le_mans_rollers_live_app/data/services/api/users/user_api_client.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [UserRepository].
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final remote = UserRepositoryRemote(
    userApiClient: ref.read(userApiClientProvider),
  );

  return UserRepositoryImpl(
    remote: remote,
    authNotifier: ref.read(authNotifierProvider.notifier),
  );
});

/// Repository interface for the session of the signed in user.
abstract class UserRepository {
  /// Email of the signed in user, null when nobody is signed in.
  String? getEmail();

  /// Signs the user out of this device only.
  Future<void> logout();

  /// Signs the user out of every device and every application.
  Future<void> logoutAll();
}
