import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';

/// Frame of the main screens: it displays the current tab and lets the user switch tabs.
///
/// Phones get a bottom navigation bar, wider screens a navigation rail on the side.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  /// Tabs of the application, each one keeping its own state when the user leaves it.
  final StatefulNavigationShell navigationShell;

  static const double _railBreakpoint = 840;
  static const double _extendedRailBreakpoint = 1280;

  void _selectTab(int index) {
    /* Selecting the tab already displayed brings it back to its first screen */
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      (
        icon: Icons.leaderboard_outlined,
        selectedIcon: Icons.leaderboard,
        label: context.l10n.navRanking,
      ),
      (
        icon: Icons.star_outline_rounded,
        selectedIcon: Icons.star_rounded,
        label: context.l10n.navFavorites,
      ),
      (
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings,
        label: context.l10n.navSettings,
      ),
    ];

    final screenWidth = MediaQuery.sizeOf(context).width;
    if (screenWidth < _railBreakpoint) {
      return Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _selectTab,
          destinations: [
            for (final tab in tabs)
              NavigationDestination(
                icon: Icon(tab.icon),
                selectedIcon: Icon(tab.selectedIcon),
                label: tab.label,
              ),
          ],
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _selectTab,
            extended: screenWidth >= _extendedRailBreakpoint,
            labelType: screenWidth >= _extendedRailBreakpoint
                ? NavigationRailLabelType.none
                : NavigationRailLabelType.all,
            destinations: [
              for (final tab in tabs)
                NavigationRailDestination(
                  icon: Icon(tab.icon),
                  selectedIcon: Icon(tab.selectedIcon),
                  label: Text(tab.label),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }
}
