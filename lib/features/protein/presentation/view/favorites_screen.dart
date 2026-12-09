import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein_structure/common/platform/export_result.dart';
import 'package:protein_structure/common/widgets/app_scaffold.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';
import 'package:protein_structure/features/protein/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:protein_structure/features/protein/presentation/view/widgets/protein_card.dart';
import 'package:protein_structure/l10n/app_localizations.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<FavoritesCubit, List<ProteinModel>>(
      builder: (context, items) => AppScaffold(
        actions: [
          IconButton(
            onPressed: items.isEmpty ? null : () => _export(context),
            tooltip: l10n.actionExportFavorites,
            icon: const Icon(Icons.file_download),
          ),
        ],
        body: items.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    l10n.favoritesEmpty,
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) =>
                    ProteinCard(protein: items[index]),
              ),
      ),
    );
  }

  Future<void> _export(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<FavoritesCubit>().export();

    if (!context.mounted) return;

    final message = switch (result) {
      SavedTo(:final path) => l10n.exportSavedTo(path),
      Downloaded() => l10n.exportDownloaded,
      NotSupported() => l10n.exportNotSupported,
      ExportFailed(:final reason) => l10n.exportFailed(reason),
    };
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 8),
      ),
    );
  }
}
