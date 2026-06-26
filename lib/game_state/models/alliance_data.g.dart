// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alliance_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AllianceDataImpl _$$AllianceDataImplFromJson(Map<String, dynamic> json) =>
    _$AllianceDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      alliance: $enumDecode(_$AllianceEnumMap, json['alliance']),
      memberSystemIds:
          (json['memberSystemIds'] as List<dynamic>)
              .map((e) => e as String)
              .toList(),
      headquartersId: json['headquartersId'] as String,
    );

Map<String, dynamic> _$$AllianceDataImplToJson(_$AllianceDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'alliance': _$AllianceEnumMap[instance.alliance]!,
      'memberSystemIds': instance.memberSystemIds,
      'headquartersId': instance.headquartersId,
    };

const _$AllianceEnumMap = {
  Alliance.federation: 'federation',
  Alliance.syndicate: 'syndicate',
  Alliance.league: 'league',
  Alliance.guild: 'guild',
};
