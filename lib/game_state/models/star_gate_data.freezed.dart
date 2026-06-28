// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'star_gate_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StarGateData _$StarGateDataFromJson(Map<String, dynamic> json) {
  return _StarGateData.fromJson(json);
}

/// @nodoc
mixin _$StarGateData {
  String get destinationSystemId => throw _privateConstructorUsedError;
  double get distance => throw _privateConstructorUsedError;
  int get tollFee => throw _privateConstructorUsedError;
  bool get isOpen => throw _privateConstructorUsedError;

  /// Serializes this StarGateData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StarGateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StarGateDataCopyWith<StarGateData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StarGateDataCopyWith<$Res> {
  factory $StarGateDataCopyWith(
    StarGateData value,
    $Res Function(StarGateData) then,
  ) = _$StarGateDataCopyWithImpl<$Res, StarGateData>;
  @useResult
  $Res call({
    String destinationSystemId,
    double distance,
    int tollFee,
    bool isOpen,
  });
}

/// @nodoc
class _$StarGateDataCopyWithImpl<$Res, $Val extends StarGateData>
    implements $StarGateDataCopyWith<$Res> {
  _$StarGateDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StarGateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? destinationSystemId = null,
    Object? distance = null,
    Object? tollFee = null,
    Object? isOpen = null,
  }) {
    return _then(
      _value.copyWith(
            destinationSystemId:
                null == destinationSystemId
                    ? _value.destinationSystemId
                    : destinationSystemId // ignore: cast_nullable_to_non_nullable
                        as String,
            distance:
                null == distance
                    ? _value.distance
                    : distance // ignore: cast_nullable_to_non_nullable
                        as double,
            tollFee:
                null == tollFee
                    ? _value.tollFee
                    : tollFee // ignore: cast_nullable_to_non_nullable
                        as int,
            isOpen:
                null == isOpen
                    ? _value.isOpen
                    : isOpen // ignore: cast_nullable_to_non_nullable
                        as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StarGateDataImplCopyWith<$Res>
    implements $StarGateDataCopyWith<$Res> {
  factory _$$StarGateDataImplCopyWith(
    _$StarGateDataImpl value,
    $Res Function(_$StarGateDataImpl) then,
  ) = __$$StarGateDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String destinationSystemId,
    double distance,
    int tollFee,
    bool isOpen,
  });
}

/// @nodoc
class __$$StarGateDataImplCopyWithImpl<$Res>
    extends _$StarGateDataCopyWithImpl<$Res, _$StarGateDataImpl>
    implements _$$StarGateDataImplCopyWith<$Res> {
  __$$StarGateDataImplCopyWithImpl(
    _$StarGateDataImpl _value,
    $Res Function(_$StarGateDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StarGateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? destinationSystemId = null,
    Object? distance = null,
    Object? tollFee = null,
    Object? isOpen = null,
  }) {
    return _then(
      _$StarGateDataImpl(
        destinationSystemId:
            null == destinationSystemId
                ? _value.destinationSystemId
                : destinationSystemId // ignore: cast_nullable_to_non_nullable
                    as String,
        distance:
            null == distance
                ? _value.distance
                : distance // ignore: cast_nullable_to_non_nullable
                    as double,
        tollFee:
            null == tollFee
                ? _value.tollFee
                : tollFee // ignore: cast_nullable_to_non_nullable
                    as int,
        isOpen:
            null == isOpen
                ? _value.isOpen
                : isOpen // ignore: cast_nullable_to_non_nullable
                    as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StarGateDataImpl implements _StarGateData {
  const _$StarGateDataImpl({
    required this.destinationSystemId,
    required this.distance,
    required this.tollFee,
    required this.isOpen,
  });

  factory _$StarGateDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$StarGateDataImplFromJson(json);

  @override
  final String destinationSystemId;
  @override
  final double distance;
  @override
  final int tollFee;
  @override
  final bool isOpen;

  @override
  String toString() {
    return 'StarGateData(destinationSystemId: $destinationSystemId, distance: $distance, tollFee: $tollFee, isOpen: $isOpen)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StarGateDataImpl &&
            (identical(other.destinationSystemId, destinationSystemId) ||
                other.destinationSystemId == destinationSystemId) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.tollFee, tollFee) || other.tollFee == tollFee) &&
            (identical(other.isOpen, isOpen) || other.isOpen == isOpen));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, destinationSystemId, distance, tollFee, isOpen);

  /// Create a copy of StarGateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StarGateDataImplCopyWith<_$StarGateDataImpl> get copyWith =>
      __$$StarGateDataImplCopyWithImpl<_$StarGateDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StarGateDataImplToJson(this);
  }
}

abstract class _StarGateData implements StarGateData {
  const factory _StarGateData({
    required final String destinationSystemId,
    required final double distance,
    required final int tollFee,
    required final bool isOpen,
  }) = _$StarGateDataImpl;

  factory _StarGateData.fromJson(Map<String, dynamic> json) =
      _$StarGateDataImpl.fromJson;

  @override
  String get destinationSystemId;
  @override
  double get distance;
  @override
  int get tollFee;
  @override
  bool get isOpen;

  /// Create a copy of StarGateData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StarGateDataImplCopyWith<_$StarGateDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
