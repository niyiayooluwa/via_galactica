// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SystemDataImpl _$$SystemDataImplFromJson(
  Map<String, dynamic> json,
) => _$SystemDataImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  x: (json['x'] as num).toDouble(),
  y: (json['y'] as num).toDouble(),
  wealth: (json['wealth'] as num).toDouble(),
  security: (json['security'] as num).toDouble(),
  government: $enumDecode(_$GovernmentEnumMap, json['government']),
  status: $enumDecode(_$SystemStatusEnumMap, json['status']),
  stormFrequency: $enumDecode(_$StormFrequencyEnumMap, json['stormFrequency']),
  demandMap: (json['demandMap'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  supplyMap: (json['supplyMap'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  neighbourIds:
      (json['neighbourIds'] as List<dynamic>).map((e) => e as String).toList(),
  allianceId: json['allianceId'] as String?,
  lastVisited: (json['lastVisited'] as num?)?.toInt(),
  starGate:
      json['starGate'] == null
          ? null
          : StarGateData.fromJson(json['starGate'] as Map<String, dynamic>),
  offersTraining: json['offersTraining'] as bool? ?? false,
  availableCrew:
      (json['availableCrew'] as List<dynamic>?)
          ?.map((e) => CrewMember.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$SystemDataImplToJson(_$SystemDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'x': instance.x,
      'y': instance.y,
      'wealth': instance.wealth,
      'security': instance.security,
      'government': _$GovernmentEnumMap[instance.government]!,
      'status': _$SystemStatusEnumMap[instance.status]!,
      'stormFrequency': _$StormFrequencyEnumMap[instance.stormFrequency]!,
      'demandMap': instance.demandMap,
      'supplyMap': instance.supplyMap,
      'neighbourIds': instance.neighbourIds,
      'allianceId': instance.allianceId,
      'lastVisited': instance.lastVisited,
      'starGate': instance.starGate,
      'offersTraining': instance.offersTraining,
      'availableCrew': instance.availableCrew,
    };

const _$GovernmentEnumMap = {
  Government.democratic: 'democratic',
  Government.corporate: 'corporate',
  Government.ascetic: 'ascetic',
  Government.fascist: 'fascist',
  Government.anarchy: 'anarchy',
};

const _$SystemStatusEnumMap = {
  SystemStatus.normal: 'normal',
  SystemStatus.cloaked: 'cloaked',
  SystemStatus.uninhabited: 'uninhabited',
  SystemStatus.destroyed: 'destroyed',
};

const _$StormFrequencyEnumMap = {
  StormFrequency.none: 'none',
  StormFrequency.low: 'low',
  StormFrequency.medium: 'medium',
  StormFrequency.high: 'high',
};
