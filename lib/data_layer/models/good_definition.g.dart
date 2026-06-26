// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'good_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GoodDefinition _$GoodDefinitionFromJson(Map<String, dynamic> json) =>
    _GoodDefinition(
      id: json['id'] as String,
      name: json['name'] as String,
      basePrice: (json['basePrice'] as num).toInt(),
      volatility: (json['volatility'] as num).toDouble(),
      legalStatus: (json['legalStatus'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, $enumDecode(_$GoodLegalStatusEnumMap, e)),
      ),
    );

Map<String, dynamic> _$GoodDefinitionToJson(_GoodDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'basePrice': instance.basePrice,
      'volatility': instance.volatility,
      'legalStatus': instance.legalStatus.map(
        (k, e) => MapEntry(k, _$GoodLegalStatusEnumMap[e]!),
      ),
    };

const _$GoodLegalStatusEnumMap = {
  GoodLegalStatus.legal: 'legal',
  GoodLegalStatus.illegal: 'illegal',
  GoodLegalStatus.restricted: 'restricted',
};
