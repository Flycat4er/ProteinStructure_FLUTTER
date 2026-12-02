// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'protein_search_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProteinSearchResponseDto _$ProteinSearchResponseDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProteinSearchResponseDto', json, ($checkedConvert) {
  final val = ProteinSearchResponseDto(
    totalCount: $checkedConvert(
      'total_count',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    resultSet: $checkedConvert(
      'result_set',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) =>
                    ProteinSearchResultDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    ),
  );
  return val;
}, fieldKeyMap: const {'totalCount': 'total_count', 'resultSet': 'result_set'});

Map<String, dynamic> _$ProteinSearchResponseDtoToJson(
  ProteinSearchResponseDto instance,
) => <String, dynamic>{
  'total_count': instance.totalCount,
  'result_set': instance.resultSet,
};

ProteinSearchResultDto _$ProteinSearchResultDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProteinSearchResultDto', json, ($checkedConvert) {
  final val = ProteinSearchResultDto(
    identifier: $checkedConvert('identifier', (v) => v as String),
    score: $checkedConvert('score', (v) => (v as num?)?.toDouble()),
  );
  return val;
});

Map<String, dynamic> _$ProteinSearchResultDtoToJson(
  ProteinSearchResultDto instance,
) => <String, dynamic>{
  'identifier': instance.identifier,
  'score': instance.score,
};
