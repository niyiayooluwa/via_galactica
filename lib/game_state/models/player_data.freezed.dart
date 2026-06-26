// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PlayerData _$PlayerDataFromJson(Map<String, dynamic> json) {
  return _PlayerData.fromJson(json);
}

/// @nodoc
mixin _$PlayerData {
  int get credits => throw _privateConstructorUsedError;
  String get shipId => throw _privateConstructorUsedError;
  String get currentSystemId => throw _privateConstructorUsedError;
  Map<String, int> get cargoHold => throw _privateConstructorUsedError;
  Map<SkillType, int> get skills => throw _privateConstructorUsedError;
  Map<String, PoliceRecord> get policeRecords =>
      throw _privateConstructorUsedError;
  Map<String, Map<String, int>> get warehouseHolds =>
      throw _privateConstructorUsedError;
  int get startingCredits => throw _privateConstructorUsedError;

  /// Serializes this PlayerData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlayerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlayerDataCopyWith<PlayerData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerDataCopyWith<$Res> {
  factory $PlayerDataCopyWith(
    PlayerData value,
    $Res Function(PlayerData) then,
  ) = _$PlayerDataCopyWithImpl<$Res, PlayerData>;
  @useResult
  $Res call({
    int credits,
    String shipId,
    String currentSystemId,
    Map<String, int> cargoHold,
    Map<SkillType, int> skills,
    Map<String, PoliceRecord> policeRecords,
    Map<String, Map<String, int>> warehouseHolds,
    int startingCredits,
  });
}

/// @nodoc
class _$PlayerDataCopyWithImpl<$Res, $Val extends PlayerData>
    implements $PlayerDataCopyWith<$Res> {
  _$PlayerDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlayerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? credits = null,
    Object? shipId = null,
    Object? currentSystemId = null,
    Object? cargoHold = null,
    Object? skills = null,
    Object? policeRecords = null,
    Object? warehouseHolds = null,
    Object? startingCredits = null,
  }) {
    return _then(
      _value.copyWith(
            credits:
                null == credits
                    ? _value.credits
                    : credits // ignore: cast_nullable_to_non_nullable
                        as int,
            shipId:
                null == shipId
                    ? _value.shipId
                    : shipId // ignore: cast_nullable_to_non_nullable
                        as String,
            currentSystemId:
                null == currentSystemId
                    ? _value.currentSystemId
                    : currentSystemId // ignore: cast_nullable_to_non_nullable
                        as String,
            cargoHold:
                null == cargoHold
                    ? _value.cargoHold
                    : cargoHold // ignore: cast_nullable_to_non_nullable
                        as Map<String, int>,
            skills:
                null == skills
                    ? _value.skills
                    : skills // ignore: cast_nullable_to_non_nullable
                        as Map<SkillType, int>,
            policeRecords:
                null == policeRecords
                    ? _value.policeRecords
                    : policeRecords // ignore: cast_nullable_to_non_nullable
                        as Map<String, PoliceRecord>,
            warehouseHolds:
                null == warehouseHolds
                    ? _value.warehouseHolds
                    : warehouseHolds // ignore: cast_nullable_to_non_nullable
                        as Map<String, Map<String, int>>,
            startingCredits:
                null == startingCredits
                    ? _value.startingCredits
                    : startingCredits // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PlayerDataImplCopyWith<$Res>
    implements $PlayerDataCopyWith<$Res> {
  factory _$$PlayerDataImplCopyWith(
    _$PlayerDataImpl value,
    $Res Function(_$PlayerDataImpl) then,
  ) = __$$PlayerDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int credits,
    String shipId,
    String currentSystemId,
    Map<String, int> cargoHold,
    Map<SkillType, int> skills,
    Map<String, PoliceRecord> policeRecords,
    Map<String, Map<String, int>> warehouseHolds,
    int startingCredits,
  });
}

/// @nodoc
class __$$PlayerDataImplCopyWithImpl<$Res>
    extends _$PlayerDataCopyWithImpl<$Res, _$PlayerDataImpl>
    implements _$$PlayerDataImplCopyWith<$Res> {
  __$$PlayerDataImplCopyWithImpl(
    _$PlayerDataImpl _value,
    $Res Function(_$PlayerDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlayerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? credits = null,
    Object? shipId = null,
    Object? currentSystemId = null,
    Object? cargoHold = null,
    Object? skills = null,
    Object? policeRecords = null,
    Object? warehouseHolds = null,
    Object? startingCredits = null,
  }) {
    return _then(
      _$PlayerDataImpl(
        credits:
            null == credits
                ? _value.credits
                : credits // ignore: cast_nullable_to_non_nullable
                    as int,
        shipId:
            null == shipId
                ? _value.shipId
                : shipId // ignore: cast_nullable_to_non_nullable
                    as String,
        currentSystemId:
            null == currentSystemId
                ? _value.currentSystemId
                : currentSystemId // ignore: cast_nullable_to_non_nullable
                    as String,
        cargoHold:
            null == cargoHold
                ? _value._cargoHold
                : cargoHold // ignore: cast_nullable_to_non_nullable
                    as Map<String, int>,
        skills:
            null == skills
                ? _value._skills
                : skills // ignore: cast_nullable_to_non_nullable
                    as Map<SkillType, int>,
        policeRecords:
            null == policeRecords
                ? _value._policeRecords
                : policeRecords // ignore: cast_nullable_to_non_nullable
                    as Map<String, PoliceRecord>,
        warehouseHolds:
            null == warehouseHolds
                ? _value._warehouseHolds
                : warehouseHolds // ignore: cast_nullable_to_non_nullable
                    as Map<String, Map<String, int>>,
        startingCredits:
            null == startingCredits
                ? _value.startingCredits
                : startingCredits // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PlayerDataImpl implements _PlayerData {
  const _$PlayerDataImpl({
    required this.credits,
    required this.shipId,
    required this.currentSystemId,
    required final Map<String, int> cargoHold,
    required final Map<SkillType, int> skills,
    required final Map<String, PoliceRecord> policeRecords,
    required final Map<String, Map<String, int>> warehouseHolds,
    required this.startingCredits,
  }) : _cargoHold = cargoHold,
       _skills = skills,
       _policeRecords = policeRecords,
       _warehouseHolds = warehouseHolds;

  factory _$PlayerDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlayerDataImplFromJson(json);

  @override
  final int credits;
  @override
  final String shipId;
  @override
  final String currentSystemId;
  final Map<String, int> _cargoHold;
  @override
  Map<String, int> get cargoHold {
    if (_cargoHold is EqualUnmodifiableMapView) return _cargoHold;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_cargoHold);
  }

  final Map<SkillType, int> _skills;
  @override
  Map<SkillType, int> get skills {
    if (_skills is EqualUnmodifiableMapView) return _skills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_skills);
  }

  final Map<String, PoliceRecord> _policeRecords;
  @override
  Map<String, PoliceRecord> get policeRecords {
    if (_policeRecords is EqualUnmodifiableMapView) return _policeRecords;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_policeRecords);
  }

  final Map<String, Map<String, int>> _warehouseHolds;
  @override
  Map<String, Map<String, int>> get warehouseHolds {
    if (_warehouseHolds is EqualUnmodifiableMapView) return _warehouseHolds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_warehouseHolds);
  }

  @override
  final int startingCredits;

  @override
  String toString() {
    return 'PlayerData(credits: $credits, shipId: $shipId, currentSystemId: $currentSystemId, cargoHold: $cargoHold, skills: $skills, policeRecords: $policeRecords, warehouseHolds: $warehouseHolds, startingCredits: $startingCredits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerDataImpl &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.shipId, shipId) || other.shipId == shipId) &&
            (identical(other.currentSystemId, currentSystemId) ||
                other.currentSystemId == currentSystemId) &&
            const DeepCollectionEquality().equals(
              other._cargoHold,
              _cargoHold,
            ) &&
            const DeepCollectionEquality().equals(other._skills, _skills) &&
            const DeepCollectionEquality().equals(
              other._policeRecords,
              _policeRecords,
            ) &&
            const DeepCollectionEquality().equals(
              other._warehouseHolds,
              _warehouseHolds,
            ) &&
            (identical(other.startingCredits, startingCredits) ||
                other.startingCredits == startingCredits));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    credits,
    shipId,
    currentSystemId,
    const DeepCollectionEquality().hash(_cargoHold),
    const DeepCollectionEquality().hash(_skills),
    const DeepCollectionEquality().hash(_policeRecords),
    const DeepCollectionEquality().hash(_warehouseHolds),
    startingCredits,
  );

  /// Create a copy of PlayerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerDataImplCopyWith<_$PlayerDataImpl> get copyWith =>
      __$$PlayerDataImplCopyWithImpl<_$PlayerDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlayerDataImplToJson(this);
  }
}

abstract class _PlayerData implements PlayerData {
  const factory _PlayerData({
    required final int credits,
    required final String shipId,
    required final String currentSystemId,
    required final Map<String, int> cargoHold,
    required final Map<SkillType, int> skills,
    required final Map<String, PoliceRecord> policeRecords,
    required final Map<String, Map<String, int>> warehouseHolds,
    required final int startingCredits,
  }) = _$PlayerDataImpl;

  factory _PlayerData.fromJson(Map<String, dynamic> json) =
      _$PlayerDataImpl.fromJson;

  @override
  int get credits;
  @override
  String get shipId;
  @override
  String get currentSystemId;
  @override
  Map<String, int> get cargoHold;
  @override
  Map<SkillType, int> get skills;
  @override
  Map<String, PoliceRecord> get policeRecords;
  @override
  Map<String, Map<String, int>> get warehouseHolds;
  @override
  int get startingCredits;

  /// Create a copy of PlayerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerDataImplCopyWith<_$PlayerDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
