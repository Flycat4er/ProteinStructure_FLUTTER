import 'package:protein_structure/features/protein/data/dto/stored_protein_dto.dart';
import 'package:protein_structure/features/protein/domain/protein_method.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';

extension ProteinModelStoredMapper on ProteinModel {
  StoredProteinDto toStored() => StoredProteinDto(
    id: id,
    shortName: shortName,
    title: title,
    organism: organism,
    classification: classification,
    method: method.name,
    resolution: resolution,
    polymerComposition: polymerComposition,
    monomerCount: monomerCount,
    molecularWeightKDa: molecularWeightKDa,
    releaseDate: releaseDate,
    authors: authors,
    citationTitle: citationTitle,
    relatedIds: relatedIds,
  );
}

extension StoredProteinDtoMapper on StoredProteinDto {
  ProteinModel toModel() => ProteinModel(
    id: id,
    shortName: shortName,
    title: title,
    organism: organism,
    classification: classification,
    method: _methodsByName[method] ?? ProteinMethod.other,
    resolution: resolution,
    polymerComposition: polymerComposition,
    monomerCount: monomerCount,
    molecularWeightKDa: molecularWeightKDa,
    releaseDate: releaseDate,
    authors: authors,
    citationTitle: citationTitle,
    relatedIds: relatedIds,
  );
}

final Map<String, ProteinMethod> _methodsByName =
    ProteinMethod.values.asNameMap();
