import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:via_galactica/game_state/models/enums.dart';

part 'system_data.freezed.dart';
part 'system_data.g.dart';

@freezed
abstract class SystemData with _$SystemData {
  const factory SystemData({
    required String id,
    required String name,
    required double x,
    required double y,
    required double wealth,
    required double security,
    required Government government,
    required SystemStatus status,
    required StormFrequency stormFrequency,
    required Map<String, double> demandMap,
    required Map<String, double> supplyMap,
    required List<String> neighbourIds,
    String? allianceId,
    int? lastVisited,
  }) = _SystemData;

  factory SystemData.fromJson(Map<String, dynamic> json) =>
      _$SystemDataFromJson(json);
}
