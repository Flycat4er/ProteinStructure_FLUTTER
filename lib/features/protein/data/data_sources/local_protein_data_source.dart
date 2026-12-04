import 'dart:convert';

import 'package:protein_structure/features/protein/data/data_sources/i_local_protein_data_source.dart';
import 'package:protein_structure/features/protein/data/dto/stored_protein_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class LocalProteinDataSource implements ILocalProteinDataSource {
  LocalProteinDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const String _favoritesKey = 'favorites';

  static String _pageKey(int offset, int limit) => 'page_${offset}_$limit';
  static String _entryKey(String id) => 'entry_${id.toUpperCase()}';

  @override
  Future<List<StoredProteinDto>?> getPage({
    required int offset,
    required int limit,
  }) => _readList(_pageKey(offset, limit));

  @override
  Future<void> savePage({
    required int offset,
    required int limit,
    required List<StoredProteinDto> items,
  }) => _writeList(_pageKey(offset, limit), items);

  @override
  Future<StoredProteinDto?> getEntry(String id) async {
    final json = await _prefs.getString(_entryKey(id));
    if (json == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return StoredProteinDto.fromJson(map);
    } on Object {
      return null;
    }
  }

  @override
  Future<void> saveEntry(StoredProteinDto item) =>
      _prefs.setString(_entryKey(item.id), jsonEncode(item.toJson()));

  @override
  Future<List<StoredProteinDto>> getFavorites() async =>
      await _readList(_favoritesKey) ?? [];

  @override
  Future<void> saveFavorites(List<StoredProteinDto> items) =>
      _writeList(_favoritesKey, items);

  Future<List<StoredProteinDto>?> _readList(String key) async {
    final json = await _prefs.getString(key);
    if (json == null) return null;
    try {
      final list = jsonDecode(json) as List<dynamic>;
      return [
        for (final item in list)
          StoredProteinDto.fromJson(item as Map<String, dynamic>),
      ];
    } on Object {
      return null;
    }
  }

  Future<void> _writeList(String key, List<StoredProteinDto> items) => _prefs
      .setString(key, jsonEncode([for (final item in items) item.toJson()]));
}
