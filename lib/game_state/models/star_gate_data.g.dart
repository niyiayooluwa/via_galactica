// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'star_gate_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StarGateDataImpl _$$StarGateDataImplFromJson(Map<String, dynamic> json) =>
    _$StarGateDataImpl(
      destinationSystemId: json['destinationSystemId'] as String,
      distance: (json['distance'] as num).toDouble(),
      tollFee: (json['tollFee'] as num).toInt(),
      isOpen: json['isOpen'] as bool,
    );

Map<String, dynamic> _$$StarGateDataImplToJson(_$StarGateDataImpl instance) =>
    <String, dynamic>{
      'destinationSystemId': instance.destinationSystemId,
      'distance': instance.distance,
      'tollFee': instance.tollFee,
      'isOpen': instance.isOpen,
    };
