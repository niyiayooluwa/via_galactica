// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crew_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CrewMemberImpl _$$CrewMemberImplFromJson(Map<String, dynamic> json) =>
    _$CrewMemberImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      role: $enumDecode(_$CrewRoleEnumMap, json['role']),
      skills: (json['skills'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry($enumDecode(_$SkillTypeEnumMap, k), (e as num).toInt()),
      ),
      wageOrFare: (json['wageOrFare'] as num).toInt(),
      destinationId: json['destinationId'] as String?,
      deadlineDay: (json['deadlineDay'] as num?)?.toInt(),
      allianceId: json['allianceId'] as String?,
      isDroid: json['isDroid'] as bool,
      policeRecord: $enumDecode(_$PoliceRecordEnumMap, json['policeRecord']),
    );

Map<String, dynamic> _$$CrewMemberImplToJson(
  _$CrewMemberImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'role': _$CrewRoleEnumMap[instance.role]!,
  'skills': instance.skills.map((k, e) => MapEntry(_$SkillTypeEnumMap[k]!, e)),
  'wageOrFare': instance.wageOrFare,
  'destinationId': instance.destinationId,
  'deadlineDay': instance.deadlineDay,
  'allianceId': instance.allianceId,
  'isDroid': instance.isDroid,
  'policeRecord': _$PoliceRecordEnumMap[instance.policeRecord]!,
};

const _$CrewRoleEnumMap = {
  CrewRole.crew: 'crew',
  CrewRole.passenger: 'passenger',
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
