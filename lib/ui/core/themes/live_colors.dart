import 'package:flutter/material.dart';

/// Colors carrying a meaning specific to live timing, in addition to the Material color scheme.
///
/// Widgets read them from the theme instead of hard-coding colors, so that each of them
/// stays readable in the light and in the dark theme.
@immutable
class LiveColors extends ThemeExtension<LiveColors> {
  const LiveColors({
    required this.faster,
    required this.slower,
    required this.live,
    required this.favorite,
    required this.gold,
    required this.silver,
    required this.bronze,
  });

  /// A time better than the one it is compared to.
  final Color faster;

  /// A time worse than the one it is compared to.
  final Color slower;

  /// A race in progress.
  final Color live;

  /// A team marked as favorite.
  final Color favorite;

  /// The three first ranks.
  final Color gold;
  final Color silver;
  final Color bronze;

  static const light = LiveColors(
    faster: Color(0xFF15803D),
    slower: Color(0xFFB91C1C),
    live: Color(0xFFDC2626),
    favorite: Color(0xFFD97706),
    gold: Color(0xFFB7791F),
    silver: Color(0xFF64748B),
    bronze: Color(0xFF9A5B2E),
  );

  static const dark = LiveColors(
    faster: Color(0xFF4ADE80),
    slower: Color(0xFFFF7A7A),
    live: Color(0xFFFF5A5F),
    favorite: Color(0xFFFFD43B),
    gold: Color(0xFFFFD43B),
    silver: Color(0xFFCBD5E1),
    bronze: Color(0xFFE0995E),
  );

  /// Color of a rank: the podium colors for the three first ranks, null for the others.
  Color? ofRank(int? rank) {
    switch (rank) {
      case 1:
        return gold;
      case 2:
        return silver;
      case 3:
        return bronze;
      default:
        return null;
    }
  }

  @override
  LiveColors copyWith({
    Color? faster,
    Color? slower,
    Color? live,
    Color? favorite,
    Color? gold,
    Color? silver,
    Color? bronze,
  }) {
    return LiveColors(
      faster: faster ?? this.faster,
      slower: slower ?? this.slower,
      live: live ?? this.live,
      favorite: favorite ?? this.favorite,
      gold: gold ?? this.gold,
      silver: silver ?? this.silver,
      bronze: bronze ?? this.bronze,
    );
  }

  @override
  LiveColors lerp(LiveColors? other, double t) {
    if (other == null) {
      return this;
    }

    return LiveColors(
      faster: Color.lerp(faster, other.faster, t)!,
      slower: Color.lerp(slower, other.slower, t)!,
      live: Color.lerp(live, other.live, t)!,
      favorite: Color.lerp(favorite, other.favorite, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      silver: Color.lerp(silver, other.silver, t)!,
      bronze: Color.lerp(bronze, other.bronze, t)!,
    );
  }
}

/// Shortcuts to read the theme from a widget.
extension ThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;

  TextTheme get textStyles => Theme.of(this).textTheme;

  LiveColors get liveColors => Theme.of(this).extension<LiveColors>()!;
}
