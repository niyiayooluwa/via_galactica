// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ship_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ShipDefinition _$ShipDefinitionFromJson(Map<String, dynamic> json) {
  return _ShipDefinition.fromJson(json);
}

/// @nodoc
mixin _$ShipDefinition {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get cargoCapacity => throw _privateConstructorUsedError;
  double get fuelCapacity => throw _privateConstructorUsedError;
  int get maxHull => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;

  /// Serializes this ShipDefinition to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShipDefinition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShipDefinitionCopyWith<ShipDefinition> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShipDefinitionCopyWith<$Res> {
  factory $ShipDefinitionCopyWith(
    ShipDefinition value,
    $Res Function(ShipDefinition) then,
  ) = _$ShipDefinitionCopyWithImpl<$Res, ShipDefinition>;
  @useResult
  $Res call({
    String id,
    String name,
    int cargoCapacity,
    double fuelCapacity,
    int maxHull,
    int price,
  });
}

/// @nodoc
class _$ShipDefinitionCopyWithImpl<$Res, $Val extends ShipDefinition>
    implements $ShipDefinitionCopyWith<$Res> {
  _$ShipDefinitionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShipDefinition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? cargoCapacity = null,
    Object? fuelCapacity = null,
    Object? maxHull = null,
    Object? price = null,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            cargoCapacity:
                null == cargoCapacity
                    ? _value.cargoCapacity
                    : cargoCapacity // ignore: cast_nullable_to_non_nullable
                        as int,
            fuelCapacity:
                null == fuelCapacity
                    ? _value.fuelCapacity
                    : fuelCapacity // ignore: cast_nullable_to_non_nullable
                        as double,
            maxHull:
                null == maxHull
                    ? _value.maxHull
                    : maxHull // ignore: cast_nullable_to_non_nullable
                        as int,
            price:
                null == price
                    ? _value.price
                    : price // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShipDefinitionImplCopyWith<$Res>
    implements $ShipDefinitionCopyWith<$Res> {
  factory _$$ShipDefinitionImplCopyWith(
    _$ShipDefinitionImpl value,
    $Res Function(_$ShipDefinitionImpl) then,
  ) = __$$ShipDefinitionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    int cargoCapacity,
    double fuelCapacity,
    int maxHull,
    int price,
  });
}

/// @nodoc
class __$$ShipDefinitionImplCopyWithImpl<$Res>
    extends _$ShipDefinitionCopyWithImpl<$Res, _$ShipDefinitionImpl>
    implements _$$ShipDefinitionImplCopyWith<$Res> {
  __$$ShipDefinitionImplCopyWithImpl(
    _$ShipDefinitionImpl _value,
    $Res Function(_$ShipDefinitionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShipDefinition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? cargoCapacity = null,
    Object? fuelCapacity = null,
    Object? maxHull = null,
    Object? price = null,
  }) {
    return _then(
      _$ShipDefinitionImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        cargoCapacity:
            null == cargoCapacity
                ? _value.cargoCapacity
                : cargoCapacity // ignore: cast_nullable_to_non_nullable
                    as int,
        fuelCapacity:
            null == fuelCapacity
                ? _value.fuelCapacity
                : fuelCapacity // ignore: cast_nullable_to_non_nullable
                    as double,
        maxHull:
            null == maxHull
                ? _value.maxHull
                : maxHull // ignore: cast_nullable_to_non_nullable
                    as int,
        price:
            null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShipDefinitionImpl implements _ShipDefinition {
  const _$ShipDefinitionImpl({
    required this.id,
    required this.name,
    required this.cargoCapacity,
    required this.fuelCapacity,
    required this.maxHull,
    required this.price,
  });

  factory _$ShipDefinitionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShipDefinitionImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final int cargoCapacity;
  @override
  final double fuelCapacity;
  @override
  final int maxHull;
  @override
  final int price;

  @override
  String toString() {
    return 'ShipDefinition(id: $id, name: $name, cargoCapacity: $cargoCapacity, fuelCapacity: $fuelCapacity, maxHull: $maxHull, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShipDefinitionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.cargoCapacity, cargoCapacity) ||
                other.cargoCapacity == cargoCapacity) &&
            (identical(other.fuelCapacity, fuelCapacity) ||
                other.fuelCapacity == fuelCapacity) &&
            (identical(other.maxHull, maxHull) || other.maxHull == maxHull) &&
            (identical(other.price, price) || other.price == price));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    cargoCapacity,
    fuelCapacity,
    maxHull,
    price,
  );

  /// Create a copy of ShipDefinition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShipDefinitionImplCopyWith<_$ShipDefinitionImpl> get copyWith =>
      __$$ShipDefinitionImplCopyWithImpl<_$ShipDefinitionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ShipDefinitionImplToJson(this);
  }
}

abstract class _ShipDefinition implements ShipDefinition {
  const factory _ShipDefinition({
    required final String id,
    required final String name,
    required final int cargoCapacity,
    required final double fuelCapacity,
    required final int maxHull,
    required final int price,
  }) = _$ShipDefinitionImpl;

  factory _ShipDefinition.fromJson(Map<String, dynamic> json) =
      _$ShipDefinitionImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get cargoCapacity;
  @override
  double get fuelCapacity;
  @override
  int get maxHull;
  @override
  int get price;

  /// Create a copy of ShipDefinition
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShipDefinitionImplCopyWith<_$ShipDefinitionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
