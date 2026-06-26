// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlayerDataImpl _$$PlayerDataImplFromJson(Map<String, dynamic> json) =>
    _$PlayerDataImpl(
      credits: (json['credits'] as num).toInt(),
      shipId: json['shipId'] as String,
      currentSystemId: json['currentSystemId'] as String,
      cargoHold: Map<String, int>.from(json['cargoHold'] as Map),
      skills: (json['skills'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry($enumDecode(_$SkillTypeEnumMap, k), (e as num).toInt()),
      ),
      policeRecords: (json['policeRecords'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, $enumDecode(_$PoliceRecordEnumMap, e)),
      ),
      warehouseHolds: (json['warehouseHolds'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, Map<String, int>.from(e as Map)),
      ),
      startingCredits: (json['startingCredits'] as num).toInt(),
    );

Map<String, dynamic> _$$PlayerDataImplToJson(
  _$PlayerDataImpl instance,
) => <String, dynamic>{
  'credits': instance.credits,
  'shipId': instance.shipId,
  'currentSystemId': instance.currentSystemId,
  'cargoHold': instance.cargoHold,
  'skills': instance.skills.map((k, e) => MapEntry(_$SkillTypeEnumMap[k]!, e)),
  'policeRecords': instance.policeRecords.map(
    (k, e) => MapEntry(k, _$PoliceRecordEnumMap[e]!),
  ),
  'warehouseHolds': instance.warehouseHolds,
  'startingCredits': instance.startingCredits,
};

const _$SkillTypeEnumMap = {
  SkillType.negotiator: 'negotiator',
  SkillType.pilot: 'pilot',
  SkillType.warrior: 'warrior',
  SkillType.technician: 'technician',
};

const _$PoliceRecordEnumMap = {
  PoliceRecord.clean: 'clean',
  PoliceRecord.minor: 'minor',
  PoliceRecord.serious: 'serious',
  PoliceRecord.immune: 'immune',
};
