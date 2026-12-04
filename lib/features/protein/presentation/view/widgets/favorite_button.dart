import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';
import 'package:protein_structure/features/protein/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:protein_structure/l10n/app_localizations.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.protein});

  final ProteinModel protein;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selected = context.watch<FavoritesCubit>().contains(protein.id);
    return IconButton(
      onPressed: () => context.read<FavoritesCubit>().toggle(protein),
      tooltip: selected ? l10n.actionRemoveFavorite : l10n.actionAddFavorite,
      icon: Icon(selected ? Icons.star : Icons.star_border),
    );
  }
}
