// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_protein_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredProteinDto _$StoredProteinDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredProteinDto', json, ($checkedConvert) {
  final val = StoredProteinDto(
    id: $checkedConvert('id', (v) => v as String),
    shortName: $checkedConvert('shortName', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    organism: $checkedConvert('organism', (v) => v as String?),
    classification: $checkedConvert('classification', (v) => v as String?),
    method: $checkedConvert('method', (v) => v as String),
    resolution: $checkedConvert('resolution', (v) => (v as num?)?.toDouble()),
    polymerComposition: $checkedConvert(
      'polymerComposition',
      (v) => v as String?,
    ),
    monomerCount: $checkedConvert('monomerCount', (v) => (v as num?)?.toInt()),
    molecularWeightKDa: $checkedConvert(
      'molecularWeightKDa',
      (v) => (v as num?)?.toDouble(),
    ),
    releaseDate: $checkedConvert('releaseDate', (v) => v as String?),
    authors: $checkedConvert(
      'authors',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
    ),
    citationTitle: $checkedConvert('citationTitle', (v) => v as String?),
    relatedIds: $checkedConvert(
      'relatedIds',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
    ),
  );
  return val;
});

Map<String, dynamic> _$StoredProteinDtoToJson(StoredProteinDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shortName': instance.shortName,
      'title': instance.title,
      'organism': instance.organism,
      'classification': instance.classification,
      'method': instance.method,
      'resolution': instance.resolution,
      'polymerComposition': instance.polymerComposition,
      'monomerCount': instance.monomerCount,
      'molecularWeightKDa': instance.molecularWeightKDa,
      'releaseDate': instance.releaseDate,
      'authors': instance.authors,
      'citationTitle': instance.citationTitle,
      'relatedIds': instance.relatedIds,
    };
