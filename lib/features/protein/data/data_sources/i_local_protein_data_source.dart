import 'package:protein_structure/features/protein/data/dto/stored_protein_dto.dart';

abstract interface class ILocalProteinDataSource {
  Future<List<StoredProteinDto>?> getPage({
    required int offset,
    required int limit,
  });

  Future<void> savePage({
    required int offset,
    required int limit,
    required List<StoredProteinDto> items,
  });

  Future<StoredProteinDto?> getEntry(String id);

  Future<void> saveEntry(StoredProteinDto item);

  Future<List<StoredProteinDto>> getFavorites();

  Future<void> saveFavorites(List<StoredProteinDto> items);
}
