import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/users/account_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [AccountViewModel].
final accountViewModelProvider = Provider<AccountViewModel>((ref) {
  return AccountViewModel(accountUseCase: ref.read(accountUseCaseProvider));
});

/// Provides the email of the signed in user, null when nobody is signed in.
final accountEmailProvider = Provider<String?>((ref) {
  /* Watching the authentication state recomputes the email when the user signs in or out */
  final authStatus = ref.watch(authNotifierProvider);

  return authStatus == AuthStatus.authenticated
      ? ref.read(accountUseCaseProvider).getEmail()
      : null;
});

/// View model of the account section of the settings.
class AccountViewModel {
  const AccountViewModel({required this.accountUseCase});

  final AccountUseCase accountUseCase;

  /// Signs the user out of this device only.
  Future<void> logout() {
    return accountUseCase.logout();
  }

  /// Signs the user out of every device. Returns false when the server could not be reached.
  Future<bool> logoutAll() async {
    try {
      await accountUseCase.logoutAll();
      return true;
    } catch (error) {
      debugPrint(
        'AccountViewModel: unable to sign out of every device: $error',
      );
      return false;
    }
  }
}
