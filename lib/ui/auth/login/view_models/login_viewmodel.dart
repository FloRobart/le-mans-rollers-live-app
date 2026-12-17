import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/auth/login/login_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [LoginViewModel].
final loginViewModelProvider = Provider<LoginViewModel>((ref) {
  return LoginViewModel(loginUseCase: ref.read(loginUseCaseProvider));
});

/// Provides the email used for the previous sign-in on this device, to prefill the form.
final lastUsedEmailProvider = FutureProvider.autoDispose<String?>((ref) {
  return ref.read(loginViewModelProvider).getLastUsedEmail();
});

/// View model of the login screen.
class LoginViewModel {
  const LoginViewModel({required this.loginUseCase});

  final LoginUseCase loginUseCase;

  Future<String?> getLastUsedEmail() {
    return loginUseCase.getEmail;
  }

  /// Asks for a verification code to be sent to [email]. Returns false when the request failed.
  Future<bool> requestLoginCode(String email) async {
    try {
      await loginUseCase.loginRequest(email.trim());
      return true;
    } catch (error) {
      debugPrint(
        'LoginViewModel: unable to request a verification code: $error',
      );
      return false;
    }
  }
}
