import 'package:protein_structure/common/platform/file_export.dart';
import 'package:protein_structure/features/protein/data/data_sources/i_local_protein_data_source.dart';
import 'package:protein_structure/features/protein/data/mappers/stored_protein_mapper.dart';
import 'package:protein_structure/features/protein/domain/i_favorites_repository.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';

final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalProteinDataSource _local;

  static const String _fileName = 'protein_favorites.csv';

  @override
  Future<List<ProteinModel>> getAll() async => [
    for (final item in await _local.getFavorites()) item.toModel(),
  ];

  @override
  Future<void> saveAll(List<ProteinModel> items) =>
      _local.saveFavorites([for (final item in items) item.toStored()]);

  @override
  Future<ExportResult> export(List<ProteinModel> items) {
    final lines = [
      'id,name,organism,classification,method,resolution,weight_kda,residues,release_date',
      for (final item in items)
        [
          _csvCell(item.id),
          _csvCell(item.shortName),
          _csvCell(item.organism),
          _csvCell(item.classification),
          _csvCell(item.method.rawName),
          _csvCell(item.resolution?.toStringAsFixed(2)),
          _csvCell(item.molecularWeightKDa?.toStringAsFixed(1)),
          _csvCell(item.monomerCount?.toString()),
          _csvCell(item.releaseDate),
        ].join(','),
    ];
    return exportTextFile(_fileName, '${lines.join('\n')}\n');
  }

  String _csvCell(String? value) {
    if (value == null || value.isEmpty) return '';
    if (value.contains(',') ||
        value.contains('"') ||
        value.contains('\n') ||
        value.contains('\r')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}
