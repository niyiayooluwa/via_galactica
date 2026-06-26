import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:via_galactica/game_state/models/game_message.dart';
import 'player_data.dart';
import 'ship_data.dart';
import 'system_data.dart';
import 'alliance_data.dart';
import 'enums.dart';

part 'game_state.freezed.dart';
part 'game_state.g.dart';

@freezed
abstract class GameState with _$GameState {
  const factory GameState({
    required PlayerData player,
    required ShipData ship,
    required int worldTime,
    required Map<String, SystemData> systems,
    required Map<String, AllianceData> alliances,
    required Difficulty difficulty,
    required int gameSeed,
    required List<GameMessage> messages,
  }) = _GameState;

  factory GameState.fromJson(Map<String, dynamic> json) =>
      _$GameStateFromJson(json);
}