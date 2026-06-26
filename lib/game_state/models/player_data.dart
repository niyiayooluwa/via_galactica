import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:via_galactica/game_state/models/enums.dart';

part 'player_data.freezed.dart';
part 'player_data.g.dart';

@freezed
abstract class PlayerData with _$PlayerData {
  const factory PlayerData({
    required int credits,
    required String shipId,
    required String currentSystemId,
    required Map<String, int> cargoHold,
    required Map<SkillType, int> skills,
    required Map<String, PoliceRecord> policeRecords,
    required Map<String, Map<String, int>> warehouseHolds,
    required int startingCredits,
  }) = _PlayerData;

  factory PlayerData.fromJson(Map<String, dynamic> json) =>
      _$PlayerDataFromJson(json);
}
