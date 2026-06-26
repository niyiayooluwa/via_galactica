// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'good_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GoodDefinition _$GoodDefinitionFromJson(Map<String, dynamic> json) {
  return _GoodDefinition.fromJson(json);
}

/// @nodoc
mixin _$GoodDefinition {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get basePrice => throw _privateConstructorUsedError;
  double get volatility => throw _privateConstructorUsedError;
  Map<String, GoodLegalStatus> get legalStatus =>
      throw _privateConstructorUsedError;

  /// Serializes this GoodDefinition to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GoodDefinition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GoodDefinitionCopyWith<GoodDefinition> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GoodDefinitionCopyWith<$Res> {
  factory $GoodDefinitionCopyWith(
    GoodDefinition value,
    $Res Function(GoodDefinition) then,
  ) = _$GoodDefinitionCopyWithImpl<$Res, GoodDefinition>;
  @useResult
  $Res call({
    String id,
    String name,
    int basePrice,
    double volatility,
    Map<String, GoodLegalStatus> legalStatus,
  });
}

/// @nodoc
class _$GoodDefinitionCopyWithImpl<$Res, $Val extends GoodDefinition>
    implements $GoodDefinitionCopyWith<$Res> {
  _$GoodDefinitionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GoodDefinition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? basePrice = null,
    Object? volatility = null,
    Object? legalStatus = null,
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
            basePrice:
                null == basePrice
                    ? _value.basePrice
                    : basePrice // ignore: cast_nullable_to_non_nullable
                        as int,
            volatility:
                null == volatility
                    ? _value.volatility
                    : volatility // ignore: cast_nullable_to_non_nullable
                        as double,
            legalStatus:
                null == legalStatus
                    ? _value.legalStatus
                    : legalStatus // ignore: cast_nullable_to_non_nullable
                        as Map<String, GoodLegalStatus>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GoodDefinitionImplCopyWith<$Res>
    implements $GoodDefinitionCopyWith<$Res> {
  factory _$$GoodDefinitionImplCopyWith(
    _$GoodDefinitionImpl value,
    $Res Function(_$GoodDefinitionImpl) then,
  ) = __$$GoodDefinitionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    int basePrice,
    double volatility,
    Map<String, GoodLegalStatus> legalStatus,
  });
}

/// @nodoc
class __$$GoodDefinitionImplCopyWithImpl<$Res>
    extends _$GoodDefinitionCopyWithImpl<$Res, _$GoodDefinitionImpl>
    implements _$$GoodDefinitionImplCopyWith<$Res> {
  __$$GoodDefinitionImplCopyWithImpl(
    _$GoodDefinitionImpl _value,
    $Res Function(_$GoodDefinitionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GoodDefinition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? basePrice = null,
    Object? volatility = null,
    Object? legalStatus = null,
  }) {
    return _then(
      _$GoodDefinitionImpl(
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
        basePrice:
            null == basePrice
                ? _value.basePrice
                : basePrice // ignore: cast_nullable_to_non_nullable
                    as int,
        volatility:
            null == volatility
                ? _value.volatility
                : volatility // ignore: cast_nullable_to_non_nullable
                    as double,
        legalStatus:
            null == legalStatus
                ? _value._legalStatus
                : legalStatus // ignore: cast_nullable_to_non_nullable
                    as Map<String, GoodLegalStatus>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GoodDefinitionImpl implements _GoodDefinition {
  const _$GoodDefinitionImpl({
    required this.id,
    required this.name,
    required this.basePrice,
    required this.volatility,
    required final Map<String, GoodLegalStatus> legalStatus,
  }) : _legalStatus = legalStatus;

  factory _$GoodDefinitionImpl.fromJson(Map<String, dynamic> json) =>
      _$$GoodDefinitionImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final int basePrice;
  @override
  final double volatility;
  final Map<String, GoodLegalStatus> _legalStatus;
  @override
  Map<String, GoodLegalStatus> get legalStatus {
    if (_legalStatus is EqualUnmodifiableMapView) return _legalStatus;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_legalStatus);
  }

  @override
  String toString() {
    return 'GoodDefinition(id: $id, name: $name, basePrice: $basePrice, volatility: $volatility, legalStatus: $legalStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GoodDefinitionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.basePrice, basePrice) ||
                other.basePrice == basePrice) &&
            (identical(other.volatility, volatility) ||
                other.volatility == volatility) &&
            const DeepCollectionEquality().equals(
              other._legalStatus,
              _legalStatus,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    basePrice,
    volatility,
    const DeepCollectionEquality().hash(_legalStatus),
  );

  /// Create a copy of GoodDefinition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GoodDefinitionImplCopyWith<_$GoodDefinitionImpl> get copyWith =>
      __$$GoodDefinitionImplCopyWithImpl<_$GoodDefinitionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GoodDefinitionImplToJson(this);
  }
}

abstract class _GoodDefinition implements GoodDefinition {
  const factory _GoodDefinition({
    required final String id,
    required final String name,
    required final int basePrice,
    required final double volatility,
    required final Map<String, GoodLegalStatus> legalStatus,
  }) = _$GoodDefinitionImpl;

  factory _GoodDefinition.fromJson(Map<String, dynamic> json) =
      _$GoodDefinitionImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get basePrice;
  @override
  double get volatility;
  @override
  Map<String, GoodLegalStatus> get legalStatus;

  /// Create a copy of GoodDefinition
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GoodDefinitionImplCopyWith<_$GoodDefinitionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
