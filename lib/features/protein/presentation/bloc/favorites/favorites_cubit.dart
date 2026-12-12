import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein_structure/common/platform/export_result.dart';
import 'package:protein_structure/features/protein/domain/i_favorites_repository.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';

class FavoritesCubit extends Cubit<List<ProteinModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final IFavoritesRepository _repository;

  Future<void>? _loadFuture;
  Future<void> _pending = Future<void>.value();

  Future<void> load() => _loadFuture ??= _load();

  Future<void> _load() async {
    final items = await _repository.getAll();
    if (isClosed) return;
    emit(List<ProteinModel>.unmodifiable(items));
  }

  bool contains(String id) {
    final target = id.toUpperCase();
    return state.any((item) => item.id.toUpperCase() == target);
  }

  Future<void> toggle(ProteinModel protein) {
    final operation = _pending.then((_) => _toggle(protein));

    _pending = operation.then<void>(
      (_) {},
      onError: (Object error, StackTrace stackTrace) {},
    );

    return operation;
  }

  Future<void> _toggle(ProteinModel protein) async {
    await load();
    if (isClosed) return;

    final target = protein.id.toUpperCase();
    final next = contains(target)
        ? [
            for (final item in state)
              if (item.id.toUpperCase() != target) item,
          ]
        : [...state, protein];

    await _repository.saveAll(next);
    if (isClosed) return;

    emit(List<ProteinModel>.unmodifiable(next));
  }

  Future<ExportResult> export() async {
    try {
      await load();
      await _pending;
      return await _repository.export(state);
    } on Object catch (error) {
      return ExportFailed(error.toString());
    }
  }
}
