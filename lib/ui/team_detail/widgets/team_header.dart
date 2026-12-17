import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/nationality_flag.dart';

const _placeholder = '–';

/// Identity of a team with its two ranks: in its race and in its category.
class TeamHeader extends StatelessWidget {
  const TeamHeader({super.key, required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: NationalityFlag(
                    nationalityCode: team.nationalityCode,
                    width: 36,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        team.teamName,
                        style: context.textStyles.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${team.race} · ${team.category}',
                        style: context.textStyles.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _Rank(
                    label: context.l10n.generalRank,
                    rank: team.generalRank,
                    isHighlighted: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _Rank(
                    label: context.l10n.categoryRank,
                    rank: team.categoryRank,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// A rank in a tinted box, with the podium color for the three first ranks.
class _Rank extends StatelessWidget {
  const _Rank({
    required this.label,
    required this.rank,
    this.isHighlighted = false,
  });

  final String label;
  final int? rank;

  /// Uses the brand color for the main rank.
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final background = isHighlighted
        ? context.colors.primaryContainer
        : context.colors.surfaceContainerHigh;
    final foreground = isHighlighted
        ? context.colors.onPrimaryContainer
        : context.colors.onSurface;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppTheme.cornerRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.labelMedium?.copyWith(
              color: foreground.withValues(alpha: 0.75),
            ),
          ),
          Text(
            rank?.toString() ?? _placeholder,
            style: context.textStyles.headlineMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w900,
              fontFeatures: AppTheme.tabularFigures,
            ),
          ),
        ],
      ),
    );
  }
}
