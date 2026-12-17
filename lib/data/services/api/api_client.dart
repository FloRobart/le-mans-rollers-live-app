import 'package:dio/dio.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:le_mans_rollers_live_app/data/services/interceptors/auth_interceptor.dart';

/// Provides the [Dio] instance shared by every API client.
final dioProvider = Provider<Dio>((ref) {
  /* Networks are often saturated around a race track: a request must fail fast instead of hanging */
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  dio.interceptors.add(
    AuthInterceptor(authNotifier: ref.read(authNotifierProvider.notifier)),
  );

  return dio;
});

/// Provides the [ApiClient] shared by every API client.
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(dio: ref.read(dioProvider));
});

/// HTTP methods supported by the [ApiClient].
enum HttpMethod { get, post, put, delete }

/// Thin wrapper around [Dio] used by the feature specific API clients.
class ApiClient {
  const ApiClient({required this.dio});

  final Dio dio;

  /// Sends a request to [url].
  ///
  /// When [authenticated] is true the token of the user is added to the request,
  /// and the request fails without being sent if no user is signed in.
  Future<Response> request(
    HttpMethod method,
    String url, {
    bool authenticated = true,
    Map<String, dynamic>? body,
    Map<String, String>? queryParameters,
  }) {
    return dio.request(
      Uri.parse(url).toString(),
      data: _encodeBody(method, body),
      queryParameters: queryParameters,
      options: Options(
        method: method.name.toUpperCase(),
        extra: {'authenticated': authenticated},
      ),
    );
  }

  /// A GET request has no body. The other methods always send a JSON object, even an empty one.
  Map<String, dynamic>? _encodeBody(
    HttpMethod method,
    Map<String, dynamic>? body,
  ) {
    if (method == HttpMethod.get) {
      return null;
    }

    return body ?? <String, dynamic>{};
  }
}
