import 'package:le_mans_rollers_live_app/data/repositories/users/user_repository.dart';
import 'package:le_mans_rollers_live_app/data/repositories/users/user_repository_remote.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';

class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl({required this.remote, required this.authNotifier});

  final UserRepositoryRemote remote;
  final AuthManager authNotifier;

  @override
  String? getEmail() {
    return authNotifier.getEmail;
  }

  @override
  Future<void> logout() {
    return authNotifier.logout();
  }

  @override
  Future<void> logoutAll() async {
    await remote.logoutAll();
    await authNotifier.logout();
  }
}
