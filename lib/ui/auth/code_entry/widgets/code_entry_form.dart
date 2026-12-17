import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/auth/code_entry/view_models/code_entry_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Form checking the verification code received by email.
class CodeEntryForm extends ConsumerStatefulWidget {
  const CodeEntryForm({super.key});

  @override
  ConsumerState<CodeEntryForm> createState() => _CodeEntryFormState();
}

class _CodeEntryFormState extends ConsumerState<CodeEntryForm> {
  final TextEditingController _codeController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || _codeController.text.trim().isEmpty) {
      return;
    }

    setState(() => _isSubmitting = true);
    final isCodeValid = await ref
        .read(codeEntryViewModelProvider)
        .verifyCode(_codeController.text);

    if (!mounted) {
      return;
    }

    setState(() => _isSubmitting = false);

    if (isCodeValid) {
      context.go(AppRoutes.settings);
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.codeInvalid)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _codeController,
          enabled: !_isSubmitting,
          autofocus: true,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.oneTimeCode],
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: context.l10n.codeLabel,
            prefixIcon: const Icon(Icons.password_rounded),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _isSubmitting ? null : _submit,
          child: _isSubmitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                )
              : Text(context.l10n.codeSubmit),
        ),
      ],
    );
  }
}
