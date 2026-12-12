import 'dart:async';

import 'package:protein_structure/common/network/load_exception.dart';
import 'package:protein_structure/features/protein/data/data_sources/i_local_protein_data_source.dart';
import 'package:protein_structure/features/protein/data/data_sources/i_protein_data_source.dart';
import 'package:protein_structure/features/protein/data/dto/polymer_entity_dto.dart';
import 'package:protein_structure/features/protein/data/mappers/protein_mapper.dart';
import 'package:protein_structure/features/protein/data/mappers/stored_protein_mapper.dart';
import 'package:protein_structure/features/protein/domain/i_protein_repository.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';
import 'package:protein_structure/features/protein/domain/protein_page_model.dart';

final class ProteinRepository implements IProteinRepository {
  const ProteinRepository(this._network, this._local);

  final IProteinDataSource _network;
  final ILocalProteinDataSource _local;

  @override
  Future<ProteinPageModel> getProteins({
    required int offset,
    required int limit,
  }) async {
    try {
      final response = await _network.search(offset: offset, limit: limit);
      final ids = [for (final item in response.resultSet) item.identifier];
      final items = ids.isEmpty ? const <ProteinModel>[] : await _loadAll(ids);
      await _local.savePage(
        offset: offset,
        limit: limit,
        items: [for (final item in items) item.toStored()],
      );
      return ProteinPageModel(items: items, fromCache: false);
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final cached = await _local.getPage(offset: offset, limit: limit);
      if (cached == null) rethrow;
      return ProteinPageModel(
        items: [for (final item in cached) item.toModel()],
        fromCache: true,
      );
    }
  }

  @override
  Future<ProteinModel> getProtein(String id) async {
    try {
      final protein = await _loadProtein(id, includeRelated: true);
      await _local.saveEntry(protein.toStored());
      return protein;
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final cached = await _local.getEntry(id);
      if (cached == null) rethrow;
      return cached.toModel();
    }
  }

  @override
  Future<List<ProteinModel>> searchProteins(
    String query, {
    int offset = 0,
    int limit = 10,
  }) async {
    final response = await _network.search(
      query: query,
      offset: offset,
      limit: limit,
    );
    final ids = [for (final item in response.resultSet) item.identifier];
    if (ids.isEmpty) return const [];
    return _loadAll(ids);
  }

  @override
  Future<List<ProteinModel>> getProteinsByIds(List<String> ids) =>
      _loadAll(ids);

  Future<List<ProteinModel>> _loadAll(Iterable<String> ids) async {
    final models = await Future.wait([
      for (final id in ids) _loadProtein(id),
    ]);
    return models;
  }

  Future<ProteinModel> _loadProtein(
    String id, {
    bool includeRelated = false,
  }) async {
    final entry = await _network.getEntry(id);

    PolymerEntityDto? polymer;
    try {
      polymer = await _network.getPolymerEntity(id);
    } on LoadException catch (error) {
      if (error is! NotFoundException && error is! BadResponseException) {
        rethrow;
      }
    }

    var relatedIds = const <String>[];
    if (includeRelated) {
      final keyword = entry.structKeywords?.pdbxKeywords?.trim();
      if (keyword != null && keyword.isNotEmpty) {
        try {
          final relResponse = await _network.search(
            query: keyword,
            offset: 0,
            limit: 6,
          );
          final target = id.toUpperCase();
          relatedIds = [
            for (final item in relResponse.resultSet)
              if (item.identifier.toUpperCase() != target) item.identifier,
          ].take(3).toList();
        } catch (_) {}
      }
    }

    return entry.toModel(
      polymer: polymer,
      relatedIds: relatedIds,
    );
  }
}
