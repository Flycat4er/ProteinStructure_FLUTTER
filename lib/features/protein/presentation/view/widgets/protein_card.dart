import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:protein_structure/common/navigation/app_router.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';
import 'package:protein_structure/features/protein/presentation/utils/protein_format.dart';
import 'package:protein_structure/features/protein/presentation/view/widgets/card_surface.dart';
import 'package:protein_structure/features/protein/presentation/view/widgets/method_badge.dart';
import 'package:protein_structure/features/protein/presentation/view/widgets/resolution_badge.dart';
import 'package:protein_structure/l10n/app_localizations.dart';

class ProteinCard extends StatelessWidget {
  const ProteinCard({
    super.key,
    required this.protein,
    this.onTap,
  });

  final ProteinModel protein;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final metricsParts = [
      if (protein.weightFormatted case final weight?) l10n.weightFormat(weight),
      if (protein.residuesFormatted case final residues?)
        l10n.residuesFormat(residues),
    ];

    return CardSurface(
      onTap: onTap ?? () => context.push(AppRoutes.detail(protein.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                protein.displayId,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              ResolutionBadge(resolution: protein.resolution),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            protein.displayName,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          if (protein.organism case final organism?) ...[
            const SizedBox(height: 2),
            Text(
              organism,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                MethodBadge(method: protein.method),
                if (metricsParts.isNotEmpty)
                  Text(
                    metricsParts.join(' • '),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
