import 'package:protein_structure/features/protein/data/dto/polymer_entity_dto.dart';
import 'package:protein_structure/features/protein/data/dto/protein_entry_dto.dart';
import 'package:protein_structure/features/protein/domain/protein_method.dart';
import 'package:protein_structure/features/protein/domain/protein_model.dart';

extension ProteinEntryDtoMapper on ProteinEntryDto {
  ProteinModel toModel({
    PolymerEntityDto? polymer,
    List<String> relatedIds = const [],
  }) {
    final rawMethod = exptl.isNotEmpty ? exptl.first.method ?? '' : '';
    final method = ProteinMethod.fromRaw(rawMethod);

    final resolution = (rcsbEntryInfo?.resolutionCombined.isNotEmpty ?? false)
        ? rcsbEntryInfo!.resolutionCombined.first
        : null;

    final shortName = _nonEmpty(polymer?.rcsbPolymerEntity?.pdbxDescription) ??
        _nonEmpty(struct?.title) ??
        rcsbId;

    final organism = (polymer?.rcsbEntitySourceOrganism.isNotEmpty ?? false)
        ? _nonEmpty(polymer!.rcsbEntitySourceOrganism.first.scientificName) ??
            _nonEmpty(polymer.rcsbEntitySourceOrganism.first.commonName)
        : null;

    final classification = _nonEmpty(structKeywords?.pdbxKeywords);
    final polymerComposition = _nonEmpty(rcsbEntryInfo?.polymerComposition);
    final monomerCount = rcsbEntryInfo?.depositedPolymerMonomerCount;
    final molecularWeight =
        rcsbEntryInfo?.molecularWeight ??
        polymer?.rcsbPolymerEntity?.formulaWeight;

    final rawDate = _nonEmpty(rcsbAccessionInfo?.initialReleaseDate);
    final releaseDate = rawDate == null
        ? null
        : (rawDate.length >= 10 ? rawDate.substring(0, 10) : rawDate);

    final authors = [
      for (final author in auditAuthor) ?_nonEmpty(author.name),
    ];

    return ProteinModel(
      id: rcsbId,
      shortName: shortName,
      title: _nonEmpty(struct?.title) ?? rcsbId,
      organism: organism,
      classification: classification,
      method: method,
      resolution: resolution,
      polymerComposition: polymerComposition,
      monomerCount: monomerCount,
      molecularWeightKDa: molecularWeight,
      releaseDate: releaseDate,
      authors: authors,
      citationTitle: _nonEmpty(rcsbPrimaryCitation?.title),
      relatedIds: relatedIds,
    );
  }
}

String? _nonEmpty(String? value) {
  final trimmed = value?.trim();
  return (trimmed != null && trimmed.isNotEmpty) ? trimmed : null;
}
