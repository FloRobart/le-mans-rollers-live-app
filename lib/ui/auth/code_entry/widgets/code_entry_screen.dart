import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/auth/code_entry/widgets/code_entry_form.dart';
import 'package:le_mans_rollers_live_app/ui/auth/widgets/auth_base.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// Second step of the sign-in: the user enters the verification code received by email.
class CodeEntryScreen extends StatelessWidget {
  const CodeEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBase(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.codeIntro,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          const CodeEntryForm(),
        ],
      ),
    );
  }
}
