import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/config/assets.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// Frame shared by the sign-in screens: a centered card with the logo and a welcome title.
class AuthBase extends StatelessWidget {
  const AuthBase({super.key, required this.body});

  final Widget body;

  static const double _maximumCardWidth = 460;

  /// Leaves the sign-in, which is always optional.
  void _goBack(BuildContext context) {
    context.canPop() ? context.pop() : context.go(AppRoutes.settings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => _goBack(context))),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maximumCardWidth),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          Assets.logo192,
                          width: 72,
                          height: 72,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        context.l10n.loginWelcome(AppConfig.appName),
                        textAlign: TextAlign.center,
                        style: context.textStyles.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 16),
                      body,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
