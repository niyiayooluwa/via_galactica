import '../../game_state/models/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';


part 'equipment_definition.freezed.dart';
part 'equipment_definition.g.dart';

@freezed
abstract class EquipmentDefinition with _$EquipmentDefinition {
  const factory EquipmentDefinition({
    required String id,
    required String name,
    required int size,
    required int price,
    required EquipmentCategory category,
    required String effectType,
    required double effectValue,
    required String description,
  }) = _EquipmentDefinition;

  factory EquipmentDefinition.fromJson(Map<String, dynamic> json) =>
      _$EquipmentDefinitionFromJson(json);
}
