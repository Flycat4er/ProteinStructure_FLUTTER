import 'package:json_annotation/json_annotation.dart';

part 'stored_protein_dto.g.dart';

@JsonSerializable(checked: true, createToJson: true, explicitToJson: true)
class StoredProteinDto {
  const StoredProteinDto({
    required this.id,
    required this.shortName,
    required this.title,
    this.organism,
    this.classification,
    required this.method,
    this.resolution,
    this.polymerComposition,
    this.monomerCount,
    this.molecularWeightKDa,
    this.releaseDate,
    this.authors = const [],
    this.citationTitle,
    this.relatedIds = const [],
  });

  factory StoredProteinDto.fromJson(Map<String, dynamic> json) =>
      _$StoredProteinDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredProteinDtoToJson(this);

  final String id;
  final String shortName;
  final String title;
  final String? organism;
  final String? classification;
  final String method;
  final double? resolution;
  final String? polymerComposition;
  final int? monomerCount;
  final double? molecularWeightKDa;
  final String? releaseDate;
  @JsonKey(defaultValue: [])
  final List<String> authors;
  final String? citationTitle;
  @JsonKey(defaultValue: [])
  final List<String> relatedIds;
}
