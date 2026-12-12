import 'package:protein_structure/common/platform/export_result.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';

abstract interface class IFavoritesRepository {
  Future<List<ProteinModel>> getAll();

  Future<void> saveAll(List<ProteinModel> items);

  Future<ExportResult> export(List<ProteinModel> items);
}
