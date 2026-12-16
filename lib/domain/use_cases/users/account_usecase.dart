import 'package:le_mans_rollers_live_app/data/repositories/users/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [AccountUseCase].
final accountUseCaseProvider = Provider<AccountUseCase>((ref) {
  return AccountUseCase(userRepository: ref.read(userRepositoryProvider));
});

/// Use case for the session of the signed in user.
class AccountUseCase {
  const AccountUseCase({required this.userRepository});

  final UserRepository userRepository;

  /// Email of the signed in user, null when nobody is signed in.
  String? getEmail() {
    return userRepository.getEmail();
  }

  /// Signs the user out of this device only.
  Future<void> logout() {
    return userRepository.logout();
  }

  /// Signs the user out of every device and every application.
  Future<void> logoutAll() {
    return userRepository.logoutAll();
  }
}
