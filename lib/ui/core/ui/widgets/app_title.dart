import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/config/assets.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// Logo and name of the application, displayed in the app bar of the main screens.
class AppTitle extends StatelessWidget {
  const AppTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(Assets.logo192, width: 32, height: 32),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            AppConfig.appName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}
