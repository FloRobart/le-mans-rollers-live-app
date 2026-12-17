import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jovial_svg/jovial_svg.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// Flags kept in memory once they left the screen, about as many as the countries of an event.
///
/// Without it, a flag scrolled out of view is forgotten, then loaded and decoded again when it
/// comes back into view: a hitch of tens of milliseconds while scrolling the ranking.
final _flagsCache = ScalableImageCache(size: 40);

/// Flag of the country of a team.
///
/// The flags are bundled with the application: they are displayed without any network request.
class NationalityFlag extends StatelessWidget {
  const NationalityFlag({
    super.key,
    required this.nationalityCode,
    this.width = 22,
  });

  /// ISO 3166-1 alpha-2 country code, null when the country of the team is unknown.
  final String? nationalityCode;
  final double width;

  static const double _aspectRatio = 3 / 2;
  static const double _cornerRadius = 3;

  /// Path of the drawing of a flag among the assets of the country_flags package.
  ///
  /// The drawings are read without the widget of the package, which cannot keep them in a cache.
  /// The package is pinned to an exact version: a new version may store its drawings elsewhere.
  @visibleForTesting
  static String drawingAssetPath(String flagCode) =>
      'packages/country_flags/res/si/$flagCode.si';

  @override
  Widget build(BuildContext context) {
    final height = width / _aspectRatio;
    final countryCode = nationalityCode;
    final flagCode = countryCode == null
        ? null
        : FlagCode.fromCountryCode(countryCode);

    if (countryCode == null || flagCode == null) {
      return SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(_cornerRadius),
          ),
        ),
      );
    }

    /* A flag is a vector drawing, some of them very detailed (the coat of arms of Spain has hundreds of shapes):
       isolated, it is drawn once and reused, instead of being drawn again whenever its row is painted */
    return Tooltip(
      message: countryCode,
      child: RepaintBoundary(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_cornerRadius),
          child: SizedBox(
            width: width,
            height: height,
            child: ScalableImageWidget.fromSISource(
              si: ScalableImageSource.fromSI(
                rootBundle,
                drawingAssetPath(flagCode),
              ),
              fit: BoxFit.cover,
              cache: _flagsCache,
            ),
          ),
        ),
      ),
    );
  }
}
