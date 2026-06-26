// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentDefinition _$EquipmentDefinitionFromJson(Map<String, dynamic> json) =>
    _EquipmentDefinition(
      id: json['id'] as String,
      name: json['name'] as String,
      size: (json['size'] as num).toInt(),
      price: (json['price'] as num).toInt(),
      category: $enumDecode(_$EquipmentCategoryEnumMap, json['category']),
      effectType: json['effectType'] as String,
      effectValue: (json['effectValue'] as num).toDouble(),
      description: json['description'] as String,
    );

Map<String, dynamic> _$EquipmentDefinitionToJson(
  _EquipmentDefinition instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'size': instance.size,
  'price': instance.price,
  'category': _$EquipmentCategoryEnumMap[instance.category]!,
  'effectType': instance.effectType,
  'effectValue': instance.effectValue,
  'description': instance.description,
};

const _$EquipmentCategoryEnumMap = {
  EquipmentCategory.weapon: 'weapon',
  EquipmentCategory.shield: 'shield',
  EquipmentCategory.propulsion: 'propulsion',
  EquipmentCategory.secureMoney: 'secureMoney',
  EquipmentCategory.shipAccessory: 'shipAccessory',
  EquipmentCategory.other: 'other',
};
