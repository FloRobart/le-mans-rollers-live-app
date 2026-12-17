import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/auth/login/widgets/login_form.dart';
import 'package:le_mans_rollers_live_app/ui/auth/login/widgets/login_help.dart';
import 'package:le_mans_rollers_live_app/ui/auth/widgets/auth_base.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// First step of the sign-in: the user enters an email address to receive a verification code.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBase(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.loginIntro,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          const LoginForm(),
          const SizedBox(height: 16),
          const LoginHelp(),
        ],
      ),
    );
  }
}
