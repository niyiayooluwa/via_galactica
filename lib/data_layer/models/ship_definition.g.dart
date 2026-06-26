// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ship_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShipDefinitionImpl _$$ShipDefinitionImplFromJson(Map<String, dynamic> json) =>
    _$ShipDefinitionImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      cargoCapacity: (json['cargoCapacity'] as num).toInt(),
      fuelCapacity: (json['fuelCapacity'] as num).toDouble(),
      maxHull: (json['maxHull'] as num).toInt(),
      price: (json['price'] as num).toInt(),
    );

Map<String, dynamic> _$$ShipDefinitionImplToJson(
  _$ShipDefinitionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'cargoCapacity': instance.cargoCapacity,
  'fuelCapacity': instance.fuelCapacity,
  'maxHull': instance.maxHull,
  'price': instance.price,
};
