// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ship_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ShipData _$ShipDataFromJson(Map<String, dynamic> json) {
  return _ShipData.fromJson(json);
}

/// @nodoc
mixin _$ShipData {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get cargoCapacity => throw _privateConstructorUsedError;
  double get fuelCapacity => throw _privateConstructorUsedError;
  double get currentFuel => throw _privateConstructorUsedError;
  int get maxHull => throw _privateConstructorUsedError;
  int get currentHull => throw _privateConstructorUsedError;
  List<String> get equipmentIds => throw _privateConstructorUsedError;
  ShipStatus get status => throw _privateConstructorUsedError;

  /// Serializes this ShipData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShipData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShipDataCopyWith<ShipData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShipDataCopyWith<$Res> {
  factory $ShipDataCopyWith(ShipData value, $Res Function(ShipData) then) =
      _$ShipDataCopyWithImpl<$Res, ShipData>;
  @useResult
  $Res call({
    String id,
    String name,
    int cargoCapacity,
    double fuelCapacity,
    double currentFuel,
    int maxHull,
    int currentHull,
    List<String> equipmentIds,
    ShipStatus status,
  });
}

/// @nodoc
class _$ShipDataCopyWithImpl<$Res, $Val extends ShipData>
    implements $ShipDataCopyWith<$Res> {
  _$ShipDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShipData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? cargoCapacity = null,
    Object? fuelCapacity = null,
    Object? currentFuel = null,
    Object? maxHull = null,
    Object? currentHull = null,
    Object? equipmentIds = null,
    Object? status = null,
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
            currentFuel:
                null == currentFuel
                    ? _value.currentFuel
                    : currentFuel // ignore: cast_nullable_to_non_nullable
                        as double,
            maxHull:
                null == maxHull
                    ? _value.maxHull
                    : maxHull // ignore: cast_nullable_to_non_nullable
                        as int,
            currentHull:
                null == currentHull
                    ? _value.currentHull
                    : currentHull // ignore: cast_nullable_to_non_nullable
                        as int,
            equipmentIds:
                null == equipmentIds
                    ? _value.equipmentIds
                    : equipmentIds // ignore: cast_nullable_to_non_nullable
                        as List<String>,
            status:
                null == status
                    ? _value.status
                    : status // ignore: cast_nullable_to_non_nullable
                        as ShipStatus,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShipDataImplCopyWith<$Res>
    implements $ShipDataCopyWith<$Res> {
  factory _$$ShipDataImplCopyWith(
    _$ShipDataImpl value,
    $Res Function(_$ShipDataImpl) then,
  ) = __$$ShipDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    int cargoCapacity,
    double fuelCapacity,
    double currentFuel,
    int maxHull,
    int currentHull,
    List<String> equipmentIds,
    ShipStatus status,
  });
}

/// @nodoc
class __$$ShipDataImplCopyWithImpl<$Res>
    extends _$ShipDataCopyWithImpl<$Res, _$ShipDataImpl>
    implements _$$ShipDataImplCopyWith<$Res> {
  __$$ShipDataImplCopyWithImpl(
    _$ShipDataImpl _value,
    $Res Function(_$ShipDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShipData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? cargoCapacity = null,
    Object? fuelCapacity = null,
    Object? currentFuel = null,
    Object? maxHull = null,
    Object? currentHull = null,
    Object? equipmentIds = null,
    Object? status = null,
  }) {
    return _then(
      _$ShipDataImpl(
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
        currentFuel:
            null == currentFuel
                ? _value.currentFuel
                : currentFuel // ignore: cast_nullable_to_non_nullable
                    as double,
        maxHull:
            null == maxHull
                ? _value.maxHull
                : maxHull // ignore: cast_nullable_to_non_nullable
                    as int,
        currentHull:
            null == currentHull
                ? _value.currentHull
                : currentHull // ignore: cast_nullable_to_non_nullable
                    as int,
        equipmentIds:
            null == equipmentIds
                ? _value._equipmentIds
                : equipmentIds // ignore: cast_nullable_to_non_nullable
                    as List<String>,
        status:
            null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                    as ShipStatus,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ShipDataImpl implements _ShipData {
  const _$ShipDataImpl({
    required this.id,
    required this.name,
    required this.cargoCapacity,
    required this.fuelCapacity,
    required this.currentFuel,
    required this.maxHull,
    required this.currentHull,
    required final List<String> equipmentIds,
    required this.status,
  }) : _equipmentIds = equipmentIds;

  factory _$ShipDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShipDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final int cargoCapacity;
  @override
  final double fuelCapacity;
  @override
  final double currentFuel;
  @override
  final int maxHull;
  @override
  final int currentHull;
  final List<String> _equipmentIds;
  @override
  List<String> get equipmentIds {
    if (_equipmentIds is EqualUnmodifiableListView) return _equipmentIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_equipmentIds);
  }

  @override
  final ShipStatus status;

  @override
  String toString() {
    return 'ShipData(id: $id, name: $name, cargoCapacity: $cargoCapacity, fuelCapacity: $fuelCapacity, currentFuel: $currentFuel, maxHull: $maxHull, currentHull: $currentHull, equipmentIds: $equipmentIds, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShipDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.cargoCapacity, cargoCapacity) ||
                other.cargoCapacity == cargoCapacity) &&
            (identical(other.fuelCapacity, fuelCapacity) ||
                other.fuelCapacity == fuelCapacity) &&
            (identical(other.currentFuel, currentFuel) ||
                other.currentFuel == currentFuel) &&
            (identical(other.maxHull, maxHull) || other.maxHull == maxHull) &&
            (identical(other.currentHull, currentHull) ||
                other.currentHull == currentHull) &&
            const DeepCollectionEquality().equals(
              other._equipmentIds,
              _equipmentIds,
            ) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    cargoCapacity,
    fuelCapacity,
    currentFuel,
    maxHull,
    currentHull,
    const DeepCollectionEquality().hash(_equipmentIds),
    status,
  );

  /// Create a copy of ShipData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShipDataImplCopyWith<_$ShipDataImpl> get copyWith =>
      __$$ShipDataImplCopyWithImpl<_$ShipDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShipDataImplToJson(this);
  }
}

abstract class _ShipData implements ShipData {
  const factory _ShipData({
    required final String id,
    required final String name,
    required final int cargoCapacity,
    required final double fuelCapacity,
    required final double currentFuel,
    required final int maxHull,
    required final int currentHull,
    required final List<String> equipmentIds,
    required final ShipStatus status,
  }) = _$ShipDataImpl;

  factory _ShipData.fromJson(Map<String, dynamic> json) =
      _$ShipDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get cargoCapacity;
  @override
  double get fuelCapacity;
  @override
  double get currentFuel;
  @override
  int get maxHull;
  @override
  int get currentHull;
  @override
  List<String> get equipmentIds;
  @override
  ShipStatus get status;

  /// Create a copy of ShipData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShipDataImplCopyWith<_$ShipDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
