import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [UserApiClient].
final userApiClientProvider = Provider<UserApiClient>((ref) {
  return UserApiClient(apiClient: ref.read(apiClientProvider));
});

/// User specific API wrapper using the shared [ApiClient] transport.
class UserApiClient {
  const UserApiClient({required this.apiClient});

  final ApiClient apiClient;

  static final String _baseUrl = '${AppConfig.authUrl}/users';

  /// Signs the user out of every device and every application.
  Future<void> logoutAll() async {
    await apiClient.request(HttpMethod.post, '$_baseUrl/logout');
  }
}
