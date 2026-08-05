import 'package:le_mans_roller_live_app/config/app_config.dart';
import 'package:le_mans_roller_live_app/config/assets.dart';
import 'package:le_mans_roller_live_app/routing/routes.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_roller_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_roller_live_app/ui/core/themes/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Widget d'en-tête (AppBar) pour les écrans de l'application.
class Header extends ConsumerWidget implements PreferredSizeWidget {
  const Header({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  /* réinitialiser la navigation puis rediriger vers home page */
  void _onPressedHomeButton(BuildContext context) {
    final String currentRoute = GoRouter.of(context).state.matchedLocation;
    if (currentRoute == AppRoutes.home) {
      return;
    }

    GoRouter.of(context).go(AppRoutes.home);
  }

  /* Redirige vers la page de profil si l'utilisateur n'est pas déjà sur cette page */
  void _onPressedProfileButton(BuildContext context) {
    final currentRoute = GoRouter.of(context).state.matchedLocation;
    if (currentRoute == AppRoutes.profile) {
      return;
    }

    GoRouter.of(context).push(AppRoutes.profile);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final themeModeAsync = ref.watch(themeControllerProvider);

    return AppBar(
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Logo et nom de l'application
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: TextButton.icon(
                    onPressed: () => _onPressedHomeButton(context),
                    icon: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Image.asset(Assets.logo_512, height: 40),
                    ),
                    label: Text(
                      AppConfig.appName,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                        fontSize: AppTheme.fontSizes[AppFontSize.xlarge],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// Actions : Changement de thème et Profil
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Bouton Changement de Thème basé sur ton ThemeController
              themeModeAsync.when(
                data: (themeMode) {
                  // Détermine l'état visuel de l'icône basé sur le système ou la sélection
                  final bool isDark = themeMode == ThemeMode.dark ||
                      (themeMode == ThemeMode.system &&
                          theme.brightness == Brightness.dark);

                  return IconButton(
                    icon: Icon(
                      isDark ? Icons.light_mode : Icons.dark_mode,
                      color: theme.iconTheme.color,
                    ),
                    onPressed: () {
                      final newMode = isDark ? ThemeMode.light : ThemeMode.dark;
                      ref.read(themeControllerProvider.notifier).setMode(newMode);
                    },
                    tooltip: isDark ? 'Passer au thème clair' : 'Passer au thème sombre',
                  );
                },
                loading: () => const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                error: (_, __) => const SizedBox.shrink(),
              ),

              const SizedBox(width: 8),

              // Bouton Profil Existant
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => _onPressedProfileButton(context),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.iconTheme.color ?? Colors.black,
                          width: 2,
                        ),
                      ),
                      child: const SizedBox(
                        width: 28,
                        height: 28,
                        child: Icon(Icons.person_outlined, size: 22),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
