import 'package:freezed_annotation/freezed_annotation.dart';

part 'ship_definition.freezed.dart';
part 'ship_definition.g.dart';

@freezed
abstract class ShipDefinition with _$ShipDefinition {
  const factory ShipDefinition({
    required String id,
    required String name,
    required int cargoCapacity,
    required double fuelCapacity,
    required int maxHull,
    required int price,
  }) = _ShipDefinition;

  factory ShipDefinition.fromJson(Map<String, dynamic> json) =>
      _$ShipDefinitionFromJson(json);
}
