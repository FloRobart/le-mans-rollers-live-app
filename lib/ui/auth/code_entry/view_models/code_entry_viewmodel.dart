import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/auth/code_entry/code_entry_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [CodeEntryViewModel].
final codeEntryViewModelProvider = Provider<CodeEntryViewModel>((ref) {
  return CodeEntryViewModel(
    codeEntryUseCase: ref.read(codeEntryUseCaseProvider),
  );
});

final _whitespacePattern = RegExp(r'\s+');

/// View model of the verification code screen.
class CodeEntryViewModel {
  const CodeEntryViewModel({required this.codeEntryUseCase});

  final CodeEntryUseCase codeEntryUseCase;

  /// Checks the code received by email. Returns false when the code is refused.
  ///
  /// Spaces are ignored: codes are often copied from an email with spaces around or inside them.
  Future<bool> verifyCode(String code) async {
    try {
      return await codeEntryUseCase.verifyCode(
        code.replaceAll(_whitespacePattern, ''),
      );
    } catch (error) {
      debugPrint('CodeEntryViewModel: verification failed: $error');
      return false;
    }
  }
}
