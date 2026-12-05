// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'polymer_entity_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PolymerEntityDto _$PolymerEntityDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PolymerEntityDto',
      json,
      ($checkedConvert) {
        final val = PolymerEntityDto(
          rcsbPolymerEntity: $checkedConvert(
            'rcsb_polymer_entity',
            (v) => v == null
                ? null
                : PolymerEntityDetailsDto.fromJson(v as Map<String, dynamic>),
          ),
          rcsbEntitySourceOrganism: $checkedConvert(
            'rcsb_entity_source_organism',
            (v) =>
                (v as List<dynamic>?)
                    ?.map(
                      (e) => EntitySourceOrganismDto.fromJson(
                        e as Map<String, dynamic>,
                      ),
                    )
                    .toList() ??
                [],
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'rcsbPolymerEntity': 'rcsb_polymer_entity',
        'rcsbEntitySourceOrganism': 'rcsb_entity_source_organism',
      },
    );

Map<String, dynamic> _$PolymerEntityDtoToJson(PolymerEntityDto instance) =>
    <String, dynamic>{
      'rcsb_polymer_entity': instance.rcsbPolymerEntity,
      'rcsb_entity_source_organism': instance.rcsbEntitySourceOrganism,
    };

PolymerEntityDetailsDto _$PolymerEntityDetailsDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'PolymerEntityDetailsDto',
  json,
  ($checkedConvert) {
    final val = PolymerEntityDetailsDto(
      pdbxDescription: $checkedConvert('pdbx_description', (v) => v as String?),
      formulaWeight: $checkedConvert(
        'formula_weight',
        (v) => (v as num?)?.toDouble(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'pdbxDescription': 'pdbx_description',
    'formulaWeight': 'formula_weight',
  },
);

Map<String, dynamic> _$PolymerEntityDetailsDtoToJson(
  PolymerEntityDetailsDto instance,
) => <String, dynamic>{
  'pdbx_description': instance.pdbxDescription,
  'formula_weight': instance.formulaWeight,
};

EntitySourceOrganismDto _$EntitySourceOrganismDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'EntitySourceOrganismDto',
  json,
  ($checkedConvert) {
    final val = EntitySourceOrganismDto(
      scientificName: $checkedConvert('scientific_name', (v) => v as String?),
      commonName: $checkedConvert('common_name', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'scientificName': 'scientific_name',
    'commonName': 'common_name',
  },
);

Map<String, dynamic> _$EntitySourceOrganismDtoToJson(
  EntitySourceOrganismDto instance,
) => <String, dynamic>{
  'scientific_name': instance.scientificName,
  'common_name': instance.commonName,
};
