// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameState _$GameStateFromJson(Map<String, dynamic> json) => _GameState(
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
);

Map<String, dynamic> _$GameStateToJson(_GameState instance) =>
    <String, dynamic>{
      'player': instance.player,
      'ship': instance.ship,
      'worldTime': instance.worldTime,
      'systems': instance.systems,
      'alliances': instance.alliances,
      'difficulty': _$DifficultyEnumMap[instance.difficulty]!,
      'gameSeed': instance.gameSeed,
    };

const _$DifficultyEnumMap = {
  Difficulty.easy: 'easy',
  Difficulty.moderate: 'moderate',
  Difficulty.hard: 'hard',
};
