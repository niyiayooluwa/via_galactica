// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SystemData _$SystemDataFromJson(Map<String, dynamic> json) {
  return _SystemData.fromJson(json);
}

/// @nodoc
mixin _$SystemData {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  double get wealth => throw _privateConstructorUsedError;
  double get security => throw _privateConstructorUsedError;
  Government get government => throw _privateConstructorUsedError;
  SystemStatus get status => throw _privateConstructorUsedError;
  StormFrequency get stormFrequency => throw _privateConstructorUsedError;
  Map<String, double> get demandMap => throw _privateConstructorUsedError;
  Map<String, double> get supplyMap => throw _privateConstructorUsedError;
  List<String> get neighbourIds => throw _privateConstructorUsedError;
  String? get allianceId => throw _privateConstructorUsedError;
  int? get lastVisited => throw _privateConstructorUsedError;
  StarGateData? get starGate => throw _privateConstructorUsedError;
  bool get offersTraining => throw _privateConstructorUsedError;
  List<CrewMember> get availableCrew => throw _privateConstructorUsedError;

  /// Serializes this SystemData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SystemData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SystemDataCopyWith<SystemData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SystemDataCopyWith<$Res> {
  factory $SystemDataCopyWith(
    SystemData value,
    $Res Function(SystemData) then,
  ) = _$SystemDataCopyWithImpl<$Res, SystemData>;
  @useResult
  $Res call({
    String id,
    String name,
    double x,
    double y,
    double wealth,
    double security,
    Government government,
    SystemStatus status,
    StormFrequency stormFrequency,
    Map<String, double> demandMap,
    Map<String, double> supplyMap,
    List<String> neighbourIds,
    String? allianceId,
    int? lastVisited,
    StarGateData? starGate,
    bool offersTraining,
    List<CrewMember> availableCrew,
  });

  $StarGateDataCopyWith<$Res>? get starGate;
}

/// @nodoc
class _$SystemDataCopyWithImpl<$Res, $Val extends SystemData>
    implements $SystemDataCopyWith<$Res> {
  _$SystemDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SystemData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? x = null,
    Object? y = null,
    Object? wealth = null,
    Object? security = null,
    Object? government = null,
    Object? status = null,
    Object? stormFrequency = null,
    Object? demandMap = null,
    Object? supplyMap = null,
    Object? neighbourIds = null,
    Object? allianceId = freezed,
    Object? lastVisited = freezed,
    Object? starGate = freezed,
    Object? offersTraining = null,
    Object? availableCrew = null,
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
            x:
                null == x
                    ? _value.x
                    : x // ignore: cast_nullable_to_non_nullable
                        as double,
            y:
                null == y
                    ? _value.y
                    : y // ignore: cast_nullable_to_non_nullable
                        as double,
            wealth:
                null == wealth
                    ? _value.wealth
                    : wealth // ignore: cast_nullable_to_non_nullable
                        as double,
            security:
                null == security
                    ? _value.security
                    : security // ignore: cast_nullable_to_non_nullable
                        as double,
            government:
                null == government
                    ? _value.government
                    : government // ignore: cast_nullable_to_non_nullable
                        as Government,
            status:
                null == status
                    ? _value.status
                    : status // ignore: cast_nullable_to_non_nullable
                        as SystemStatus,
            stormFrequency:
                null == stormFrequency
                    ? _value.stormFrequency
                    : stormFrequency // ignore: cast_nullable_to_non_nullable
                        as StormFrequency,
            demandMap:
                null == demandMap
                    ? _value.demandMap
                    : demandMap // ignore: cast_nullable_to_non_nullable
                        as Map<String, double>,
            supplyMap:
                null == supplyMap
                    ? _value.supplyMap
                    : supplyMap // ignore: cast_nullable_to_non_nullable
                        as Map<String, double>,
            neighbourIds:
                null == neighbourIds
                    ? _value.neighbourIds
                    : neighbourIds // ignore: cast_nullable_to_non_nullable
                        as List<String>,
            allianceId:
                freezed == allianceId
                    ? _value.allianceId
                    : allianceId // ignore: cast_nullable_to_non_nullable
                        as String?,
            lastVisited:
                freezed == lastVisited
                    ? _value.lastVisited
                    : lastVisited // ignore: cast_nullable_to_non_nullable
                        as int?,
            starGate:
                freezed == starGate
                    ? _value.starGate
                    : starGate // ignore: cast_nullable_to_non_nullable
                        as StarGateData?,
            offersTraining:
                null == offersTraining
                    ? _value.offersTraining
                    : offersTraining // ignore: cast_nullable_to_non_nullable
                        as bool,
            availableCrew:
                null == availableCrew
                    ? _value.availableCrew
                    : availableCrew // ignore: cast_nullable_to_non_nullable
                        as List<CrewMember>,
          )
          as $Val,
    );
  }

  /// Create a copy of SystemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StarGateDataCopyWith<$Res>? get starGate {
    if (_value.starGate == null) {
      return null;
    }

    return $StarGateDataCopyWith<$Res>(_value.starGate!, (value) {
      return _then(_value.copyWith(starGate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SystemDataImplCopyWith<$Res>
    implements $SystemDataCopyWith<$Res> {
  factory _$$SystemDataImplCopyWith(
    _$SystemDataImpl value,
    $Res Function(_$SystemDataImpl) then,
  ) = __$$SystemDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    double x,
    double y,
    double wealth,
    double security,
    Government government,
    SystemStatus status,
    StormFrequency stormFrequency,
    Map<String, double> demandMap,
    Map<String, double> supplyMap,
    List<String> neighbourIds,
    String? allianceId,
    int? lastVisited,
    StarGateData? starGate,
    bool offersTraining,
    List<CrewMember> availableCrew,
  });

  @override
  $StarGateDataCopyWith<$Res>? get starGate;
}

/// @nodoc
class __$$SystemDataImplCopyWithImpl<$Res>
    extends _$SystemDataCopyWithImpl<$Res, _$SystemDataImpl>
    implements _$$SystemDataImplCopyWith<$Res> {
  __$$SystemDataImplCopyWithImpl(
    _$SystemDataImpl _value,
    $Res Function(_$SystemDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SystemData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? x = null,
    Object? y = null,
    Object? wealth = null,
    Object? security = null,
    Object? government = null,
    Object? status = null,
    Object? stormFrequency = null,
    Object? demandMap = null,
    Object? supplyMap = null,
    Object? neighbourIds = null,
    Object? allianceId = freezed,
    Object? lastVisited = freezed,
    Object? starGate = freezed,
    Object? offersTraining = null,
    Object? availableCrew = null,
  }) {
    return _then(
      _$SystemDataImpl(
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
        x:
            null == x
                ? _value.x
                : x // ignore: cast_nullable_to_non_nullable
                    as double,
        y:
            null == y
                ? _value.y
                : y // ignore: cast_nullable_to_non_nullable
                    as double,
        wealth:
            null == wealth
                ? _value.wealth
                : wealth // ignore: cast_nullable_to_non_nullable
                    as double,
        security:
            null == security
                ? _value.security
                : security // ignore: cast_nullable_to_non_nullable
                    as double,
        government:
            null == government
                ? _value.government
                : government // ignore: cast_nullable_to_non_nullable
                    as Government,
        status:
            null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                    as SystemStatus,
        stormFrequency:
            null == stormFrequency
                ? _value.stormFrequency
                : stormFrequency // ignore: cast_nullable_to_non_nullable
                    as StormFrequency,
        demandMap:
            null == demandMap
                ? _value._demandMap
                : demandMap // ignore: cast_nullable_to_non_nullable
                    as Map<String, double>,
        supplyMap:
            null == supplyMap
                ? _value._supplyMap
                : supplyMap // ignore: cast_nullable_to_non_nullable
                    as Map<String, double>,
        neighbourIds:
            null == neighbourIds
                ? _value._neighbourIds
                : neighbourIds // ignore: cast_nullable_to_non_nullable
                    as List<String>,
        allianceId:
            freezed == allianceId
                ? _value.allianceId
                : allianceId // ignore: cast_nullable_to_non_nullable
                    as String?,
        lastVisited:
            freezed == lastVisited
                ? _value.lastVisited
                : lastVisited // ignore: cast_nullable_to_non_nullable
                    as int?,
        starGate:
            freezed == starGate
                ? _value.starGate
                : starGate // ignore: cast_nullable_to_non_nullable
                    as StarGateData?,
        offersTraining:
            null == offersTraining
                ? _value.offersTraining
                : offersTraining // ignore: cast_nullable_to_non_nullable
                    as bool,
        availableCrew:
            null == availableCrew
                ? _value._availableCrew
                : availableCrew // ignore: cast_nullable_to_non_nullable
                    as List<CrewMember>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SystemDataImpl implements _SystemData {
  const _$SystemDataImpl({
    required this.id,
    required this.name,
    required this.x,
    required this.y,
    required this.wealth,
    required this.security,
    required this.government,
    required this.status,
    required this.stormFrequency,
    required final Map<String, double> demandMap,
    required final Map<String, double> supplyMap,
    required final List<String> neighbourIds,
    this.allianceId,
    this.lastVisited,
    this.starGate,
    this.offersTraining = false,
    final List<CrewMember> availableCrew = const [],
  }) : _demandMap = demandMap,
       _supplyMap = supplyMap,
       _neighbourIds = neighbourIds,
       _availableCrew = availableCrew;

  factory _$SystemDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SystemDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final double x;
  @override
  final double y;
  @override
  final double wealth;
  @override
  final double security;
  @override
  final Government government;
  @override
  final SystemStatus status;
  @override
  final StormFrequency stormFrequency;
  final Map<String, double> _demandMap;
  @override
  Map<String, double> get demandMap {
    if (_demandMap is EqualUnmodifiableMapView) return _demandMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_demandMap);
  }

  final Map<String, double> _supplyMap;
  @override
  Map<String, double> get supplyMap {
    if (_supplyMap is EqualUnmodifiableMapView) return _supplyMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_supplyMap);
  }

  final List<String> _neighbourIds;
  @override
  List<String> get neighbourIds {
    if (_neighbourIds is EqualUnmodifiableListView) return _neighbourIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_neighbourIds);
  }

  @override
  final String? allianceId;
  @override
  final int? lastVisited;
  @override
  final StarGateData? starGate;
  @override
  @JsonKey()
  final bool offersTraining;
  final List<CrewMember> _availableCrew;
  @override
  @JsonKey()
  List<CrewMember> get availableCrew {
    if (_availableCrew is EqualUnmodifiableListView) return _availableCrew;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableCrew);
  }

  @override
  String toString() {
    return 'SystemData(id: $id, name: $name, x: $x, y: $y, wealth: $wealth, security: $security, government: $government, status: $status, stormFrequency: $stormFrequency, demandMap: $demandMap, supplyMap: $supplyMap, neighbourIds: $neighbourIds, allianceId: $allianceId, lastVisited: $lastVisited, starGate: $starGate, offersTraining: $offersTraining, availableCrew: $availableCrew)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.wealth, wealth) || other.wealth == wealth) &&
            (identical(other.security, security) ||
                other.security == security) &&
            (identical(other.government, government) ||
                other.government == government) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.stormFrequency, stormFrequency) ||
                other.stormFrequency == stormFrequency) &&
            const DeepCollectionEquality().equals(
              other._demandMap,
              _demandMap,
            ) &&
            const DeepCollectionEquality().equals(
              other._supplyMap,
              _supplyMap,
            ) &&
            const DeepCollectionEquality().equals(
              other._neighbourIds,
              _neighbourIds,
            ) &&
            (identical(other.allianceId, allianceId) ||
                other.allianceId == allianceId) &&
            (identical(other.lastVisited, lastVisited) ||
                other.lastVisited == lastVisited) &&
            (identical(other.starGate, starGate) ||
                other.starGate == starGate) &&
            (identical(other.offersTraining, offersTraining) ||
                other.offersTraining == offersTraining) &&
            const DeepCollectionEquality().equals(
              other._availableCrew,
              _availableCrew,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    x,
    y,
    wealth,
    security,
    government,
    status,
    stormFrequency,
    const DeepCollectionEquality().hash(_demandMap),
    const DeepCollectionEquality().hash(_supplyMap),
    const DeepCollectionEquality().hash(_neighbourIds),
    allianceId,
    lastVisited,
    starGate,
    offersTraining,
    const DeepCollectionEquality().hash(_availableCrew),
  );

  /// Create a copy of SystemData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemDataImplCopyWith<_$SystemDataImpl> get copyWith =>
      __$$SystemDataImplCopyWithImpl<_$SystemDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SystemDataImplToJson(this);
  }
}

abstract class _SystemData implements SystemData {
  const factory _SystemData({
    required final String id,
    required final String name,
    required final double x,
    required final double y,
    required final double wealth,
    required final double security,
    required final Government government,
    required final SystemStatus status,
    required final StormFrequency stormFrequency,
    required final Map<String, double> demandMap,
    required final Map<String, double> supplyMap,
    required final List<String> neighbourIds,
    final String? allianceId,
    final int? lastVisited,
    final StarGateData? starGate,
    final bool offersTraining,
    final List<CrewMember> availableCrew,
  }) = _$SystemDataImpl;

  factory _SystemData.fromJson(Map<String, dynamic> json) =
      _$SystemDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  double get x;
  @override
  double get y;
  @override
  double get wealth;
  @override
  double get security;
  @override
  Government get government;
  @override
  SystemStatus get status;
  @override
  StormFrequency get stormFrequency;
  @override
  Map<String, double> get demandMap;
  @override
  Map<String, double> get supplyMap;
  @override
  List<String> get neighbourIds;
  @override
  String? get allianceId;
  @override
  int? get lastVisited;
  @override
  StarGateData? get starGate;
  @override
  bool get offersTraining;
  @override
  List<CrewMember> get availableCrew;

  /// Create a copy of SystemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SystemDataImplCopyWith<_$SystemDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
