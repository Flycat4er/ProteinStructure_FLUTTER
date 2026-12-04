import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein_structure/common/platform/export_result.dart';
import 'package:protein_structure/features/protein/domain/i_favorites_repository.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';

class FavoritesCubit extends Cubit<List<ProteinModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final IFavoritesRepository _repository;

  Future<void> load() async {
    final items = await _repository.getAll();
    if (!isClosed) emit(items);
  }

  bool contains(String id) {
    final target = id.toUpperCase();
    return state.any((item) => item.id.toUpperCase() == target);
  }

  Future<void> toggle(ProteinModel protein) async {
    final target = protein.id.toUpperCase();
    final next = contains(target)
        ? [
            for (final item in state)
              if (item.id.toUpperCase() != target) item,
          ]
        : [...state, protein];
    emit(next);
    await _repository.saveAll(next);
  }

  Future<ExportResult> export() => _repository.export(state);
}
