// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'protein_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProteinEntryDto _$ProteinEntryDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ProteinEntryDto',
  json,
  ($checkedConvert) {
    final val = ProteinEntryDto(
      rcsbId: $checkedConvert('rcsb_id', (v) => v as String),
      struct: $checkedConvert(
        'struct',
        (v) => v == null
            ? null
            : EntryStructDto.fromJson(v as Map<String, dynamic>),
      ),
      structKeywords: $checkedConvert(
        'struct_keywords',
        (v) => v == null
            ? null
            : EntryStructKeywordsDto.fromJson(v as Map<String, dynamic>),
      ),
      exptl: $checkedConvert(
        'exptl',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => EntryExptlDto.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      ),
      rcsbEntryInfo: $checkedConvert(
        'rcsb_entry_info',
        (v) =>
            v == null ? null : EntryInfoDto.fromJson(v as Map<String, dynamic>),
      ),
      rcsbAccessionInfo: $checkedConvert(
        'rcsb_accession_info',
        (v) => v == null
            ? null
            : EntryAccessionInfoDto.fromJson(v as Map<String, dynamic>),
      ),
      auditAuthor: $checkedConvert(
        'audit_author',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => EntryAuthorDto.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      ),
      rcsbPrimaryCitation: $checkedConvert(
        'rcsb_primary_citation',
        (v) => v == null
            ? null
            : EntryCitationDto.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'rcsbId': 'rcsb_id',
    'structKeywords': 'struct_keywords',
    'rcsbEntryInfo': 'rcsb_entry_info',
    'rcsbAccessionInfo': 'rcsb_accession_info',
    'auditAuthor': 'audit_author',
    'rcsbPrimaryCitation': 'rcsb_primary_citation',
  },
);

Map<String, dynamic> _$ProteinEntryDtoToJson(ProteinEntryDto instance) =>
    <String, dynamic>{
      'rcsb_id': instance.rcsbId,
      'struct': instance.struct,
      'struct_keywords': instance.structKeywords,
      'exptl': instance.exptl,
      'rcsb_entry_info': instance.rcsbEntryInfo,
      'rcsb_accession_info': instance.rcsbAccessionInfo,
      'audit_author': instance.auditAuthor,
      'rcsb_primary_citation': instance.rcsbPrimaryCitation,
    };

EntryStructDto _$EntryStructDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EntryStructDto', json, ($checkedConvert) {
      final val = EntryStructDto(
        title: $checkedConvert('title', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$EntryStructDtoToJson(EntryStructDto instance) =>
    <String, dynamic>{'title': instance.title};

EntryStructKeywordsDto _$EntryStructKeywordsDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('EntryStructKeywordsDto', json, ($checkedConvert) {
  final val = EntryStructKeywordsDto(
    pdbxKeywords: $checkedConvert('pdbx_keywords', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'pdbxKeywords': 'pdbx_keywords'});

Map<String, dynamic> _$EntryStructKeywordsDtoToJson(
  EntryStructKeywordsDto instance,
) => <String, dynamic>{'pdbx_keywords': instance.pdbxKeywords};

EntryExptlDto _$EntryExptlDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EntryExptlDto', json, ($checkedConvert) {
      final val = EntryExptlDto(
        method: $checkedConvert('method', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$EntryExptlDtoToJson(EntryExptlDto instance) =>
    <String, dynamic>{'method': instance.method};

EntryInfoDto _$EntryInfoDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'EntryInfoDto',
      json,
      ($checkedConvert) {
        final val = EntryInfoDto(
          resolutionCombined: $checkedConvert(
            'resolution_combined',
            (v) =>
                (v as List<dynamic>?)
                    ?.map((e) => (e as num).toDouble())
                    .toList() ??
                [],
          ),
          molecularWeight: $checkedConvert(
            'molecular_weight',
            (v) => (v as num?)?.toDouble(),
          ),
          depositedPolymerMonomerCount: $checkedConvert(
            'deposited_polymer_monomer_count',
            (v) => (v as num?)?.toInt(),
          ),
          polymerComposition: $checkedConvert(
            'polymer_composition',
            (v) => v as String?,
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'resolutionCombined': 'resolution_combined',
        'molecularWeight': 'molecular_weight',
        'depositedPolymerMonomerCount': 'deposited_polymer_monomer_count',
        'polymerComposition': 'polymer_composition',
      },
    );

Map<String, dynamic> _$EntryInfoDtoToJson(EntryInfoDto instance) =>
    <String, dynamic>{
      'resolution_combined': instance.resolutionCombined,
      'molecular_weight': instance.molecularWeight,
      'deposited_polymer_monomer_count': instance.depositedPolymerMonomerCount,
      'polymer_composition': instance.polymerComposition,
    };

EntryAccessionInfoDto _$EntryAccessionInfoDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('EntryAccessionInfoDto', json, ($checkedConvert) {
  final val = EntryAccessionInfoDto(
    initialReleaseDate: $checkedConvert(
      'initial_release_date',
      (v) => v as String?,
    ),
  );
  return val;
}, fieldKeyMap: const {'initialReleaseDate': 'initial_release_date'});

Map<String, dynamic> _$EntryAccessionInfoDtoToJson(
  EntryAccessionInfoDto instance,
) => <String, dynamic>{'initial_release_date': instance.initialReleaseDate};

EntryAuthorDto _$EntryAuthorDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EntryAuthorDto', json, ($checkedConvert) {
      final val = EntryAuthorDto(
        name: $checkedConvert('name', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$EntryAuthorDtoToJson(EntryAuthorDto instance) =>
    <String, dynamic>{'name': instance.name};

EntryCitationDto _$EntryCitationDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EntryCitationDto', json, ($checkedConvert) {
      final val = EntryCitationDto(
        title: $checkedConvert('title', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$EntryCitationDtoToJson(EntryCitationDto instance) =>
    <String, dynamic>{'title': instance.title};
