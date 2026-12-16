import 'package:le_mans_rollers_live_app/data/services/api/users/user_api_client.dart';

/// Manages the session of the signed in user through the authentication API.
class UserRepositoryRemote {
  const UserRepositoryRemote({required this.userApiClient});

  final UserApiClient userApiClient;

  Future<void> logoutAll() {
    return userApiClient.logoutAll();
  }
}
