import 'package:dio/dio.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';

const _unauthorizedStatusCode = 401;

/// Dio interceptor adding the token of the signed in user to the requests that need it.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required this.authNotifier});

  final AuthManager authNotifier;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!_requiresAuthentication(options) ||
        options.headers.containsKey('Authorization')) {
      handler.next(options);
      return;
    }

    final token = authNotifier.getJwt;
    if (!authNotifier.isAuthenticated || token == null) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.unknown,
          error: 'AuthInterceptor: user not authenticated',
        ),
      );
      return;
    }

    options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    /* A token refused by the server (expired, revoked from another device) is useless: the user is signed out */
    final isTokenRefused =
        err.response?.statusCode == _unauthorizedStatusCode &&
        _requiresAuthentication(err.requestOptions);
    if (isTokenRefused) {
      authNotifier.logout();
    }

    handler.next(err);
  }

  bool _requiresAuthentication(RequestOptions options) {
    return options.extra['authenticated'] != false;
  }
}
