import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/auth/login/view_models/login_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Form asking for the email address the verification code is sent to.
class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  /// Prefills the form with the email of the previous sign-in, unless the user already started typing.
  void _prefillEmail(String? lastUsedEmail) {
    if (lastUsedEmail != null && _emailController.text.isEmpty) {
      _emailController.text = lastUsedEmail;
    }
  }

  Future<void> _submit() async {
    if (_isSubmitting || _emailController.text.trim().isEmpty) {
      return;
    }

    setState(() => _isSubmitting = true);
    final isCodeSent = await ref
        .read(loginViewModelProvider)
        .requestLoginCode(_emailController.text);

    if (!mounted) {
      return;
    }

    setState(() => _isSubmitting = false);

    if (isCodeSent) {
      context.push(AppRoutes.codeEntry);
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.loginFailed)));
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      lastUsedEmailProvider,
      (_, lastUsedEmail) => _prefillEmail(lastUsedEmail.value),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _emailController,
          enabled: !_isSubmitting,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.email],
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: context.l10n.emailLabel,
            hintText: context.l10n.emailHint,
            prefixIcon: const Icon(Icons.mail_outline_rounded),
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
              : Text(context.l10n.loginSubmit),
        ),
      ],
    );
  }
}
