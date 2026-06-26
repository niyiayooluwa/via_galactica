import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:via_galactica/game_state/models/enums.dart';

part 'ship_data.freezed.dart';
part 'ship_data.g.dart';

@freezed
abstract class ShipData with _$ShipData {
  const factory ShipData({
    required String id,
    required String name,
    required int cargoCapacity,
    required double fuelCapacity,
    required double currentFuel,
    required int maxHull,
    required int currentHull,
    required List<String> equipmentIds,
    required ShipStatus status,
  }) = _ShipData;

  factory ShipData.fromJson(Map<String, dynamic> json) =>
      _$ShipDataFromJson(json);
}
