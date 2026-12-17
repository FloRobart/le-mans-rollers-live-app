import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';

/// Answers to the questions a user may have before signing in, each one opened on demand.
class LoginHelp extends StatelessWidget {
  const LoginHelp({super.key});

  void _showAnswer(
    BuildContext context, {
    required String question,
    required String answer,
  }) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(question),
        content: Text(answer),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(context.l10n.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final questions = [
      (question: context.l10n.loginHowTitle, answer: context.l10n.loginHowBody),
      (
        question: context.l10n.loginNoPasswordTitle,
        answer: context.l10n.loginNoPasswordBody,
      ),
    ];

    return Column(
      children: [
        for (final entry in questions)
          TextButton.icon(
            onPressed: () => _showAnswer(
              context,
              question: entry.question,
              answer: entry.answer,
            ),
            icon: const Icon(Icons.help_outline_rounded, size: 18),
            label: Text(entry.question, textAlign: TextAlign.center),
          ),
      ],
    );
  }
}
