// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GameStateImpl _$$GameStateImplFromJson(Map<String, dynamic> json) =>
    _$GameStateImpl(
      player: PlayerData.fromJson(json['player'] as Map<String, dynamic>),
      ship: ShipData.fromJson(json['ship'] as Map<String, dynamic>),
      worldTime: (json['worldTime'] as num).toInt(),
      systems: (json['systems'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, SystemData.fromJson(e as Map<String, dynamic>)),
      ),
      alliances: (json['alliances'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, AllianceData.fromJson(e as Map<String, dynamic>)),
      ),
      difficulty: $enumDecode(_$DifficultyEnumMap, json['difficulty']),
      gameSeed: (json['gameSeed'] as num).toInt(),
      messages:
          (json['messages'] as List<dynamic>)
              .map((e) => GameMessage.fromJson(e as Map<String, dynamic>))
              .toList(),
      finance: FinanceData.fromJson(json['finance'] as Map<String, dynamic>),
      crew:
          (json['crew'] as List<dynamic>)
              .map((e) => CrewMember.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$$GameStateImplToJson(_$GameStateImpl instance) =>
    <String, dynamic>{
      'player': instance.player,
      'ship': instance.ship,
      'worldTime': instance.worldTime,
      'systems': instance.systems,
      'alliances': instance.alliances,
      'difficulty': _$DifficultyEnumMap[instance.difficulty]!,
      'gameSeed': instance.gameSeed,
      'messages': instance.messages,
      'finance': instance.finance,
      'crew': instance.crew,
    };

const _$DifficultyEnumMap = {
  Difficulty.easy: 'easy',
  Difficulty.moderate: 'moderate',
  Difficulty.hard: 'hard',
};
