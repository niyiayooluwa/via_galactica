// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ship_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShipDataImpl _$$ShipDataImplFromJson(Map<String, dynamic> json) =>
    _$ShipDataImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      cargoCapacity: (json['cargoCapacity'] as num).toInt(),
      fuelCapacity: (json['fuelCapacity'] as num).toDouble(),
      currentFuel: (json['currentFuel'] as num).toDouble(),
      maxHull: (json['maxHull'] as num).toInt(),
      currentHull: (json['currentHull'] as num).toInt(),
      equipmentIds:
          (json['equipmentIds'] as List<dynamic>)
              .map((e) => e as String)
              .toList(),
      status: $enumDecode(_$ShipStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$$ShipDataImplToJson(_$ShipDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cargoCapacity': instance.cargoCapacity,
      'fuelCapacity': instance.fuelCapacity,
      'currentFuel': instance.currentFuel,
      'maxHull': instance.maxHull,
      'currentHull': instance.currentHull,
      'equipmentIds': instance.equipmentIds,
      'status': _$ShipStatusEnumMap[instance.status]!,
    };

const _$ShipStatusEnumMap = {
  ShipStatus.operational: 'operational',
  ShipStatus.damaged: 'damaged',
  ShipStatus.destroyed: 'destroyed',
};
