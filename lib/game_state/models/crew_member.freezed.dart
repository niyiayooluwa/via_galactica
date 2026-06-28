// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crew_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CrewMember _$CrewMemberFromJson(Map<String, dynamic> json) {
  return _CrewMember.fromJson(json);
}

/// @nodoc
mixin _$CrewMember {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  CrewRole get role => throw _privateConstructorUsedError;
  Map<SkillType, int> get skills => throw _privateConstructorUsedError;
  int get wageOrFare => throw _privateConstructorUsedError;
  String? get destinationId => throw _privateConstructorUsedError;
  int? get deadlineDay => throw _privateConstructorUsedError;
  String? get allianceId => throw _privateConstructorUsedError;
  bool get isDroid => throw _privateConstructorUsedError;
  PoliceRecord get policeRecord => throw _privateConstructorUsedError;

  /// Serializes this CrewMember to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CrewMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CrewMemberCopyWith<CrewMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CrewMemberCopyWith<$Res> {
  factory $CrewMemberCopyWith(
    CrewMember value,
    $Res Function(CrewMember) then,
  ) = _$CrewMemberCopyWithImpl<$Res, CrewMember>;
  @useResult
  $Res call({
    String id,
    String name,
    CrewRole role,
    Map<SkillType, int> skills,
    int wageOrFare,
    String? destinationId,
    int? deadlineDay,
    String? allianceId,
    bool isDroid,
    PoliceRecord policeRecord,
  });
}

/// @nodoc
class _$CrewMemberCopyWithImpl<$Res, $Val extends CrewMember>
    implements $CrewMemberCopyWith<$Res> {
  _$CrewMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CrewMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? skills = null,
    Object? wageOrFare = null,
    Object? destinationId = freezed,
    Object? deadlineDay = freezed,
    Object? allianceId = freezed,
    Object? isDroid = null,
    Object? policeRecord = null,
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
            role:
                null == role
                    ? _value.role
                    : role // ignore: cast_nullable_to_non_nullable
                        as CrewRole,
            skills:
                null == skills
                    ? _value.skills
                    : skills // ignore: cast_nullable_to_non_nullable
                        as Map<SkillType, int>,
            wageOrFare:
                null == wageOrFare
                    ? _value.wageOrFare
                    : wageOrFare // ignore: cast_nullable_to_non_nullable
                        as int,
            destinationId:
                freezed == destinationId
                    ? _value.destinationId
                    : destinationId // ignore: cast_nullable_to_non_nullable
                        as String?,
            deadlineDay:
                freezed == deadlineDay
                    ? _value.deadlineDay
                    : deadlineDay // ignore: cast_nullable_to_non_nullable
                        as int?,
            allianceId:
                freezed == allianceId
                    ? _value.allianceId
                    : allianceId // ignore: cast_nullable_to_non_nullable
                        as String?,
            isDroid:
                null == isDroid
                    ? _value.isDroid
                    : isDroid // ignore: cast_nullable_to_non_nullable
                        as bool,
            policeRecord:
                null == policeRecord
                    ? _value.policeRecord
                    : policeRecord // ignore: cast_nullable_to_non_nullable
                        as PoliceRecord,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CrewMemberImplCopyWith<$Res>
    implements $CrewMemberCopyWith<$Res> {
  factory _$$CrewMemberImplCopyWith(
    _$CrewMemberImpl value,
    $Res Function(_$CrewMemberImpl) then,
  ) = __$$CrewMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    CrewRole role,
    Map<SkillType, int> skills,
    int wageOrFare,
    String? destinationId,
    int? deadlineDay,
    String? allianceId,
    bool isDroid,
    PoliceRecord policeRecord,
  });
}

/// @nodoc
class __$$CrewMemberImplCopyWithImpl<$Res>
    extends _$CrewMemberCopyWithImpl<$Res, _$CrewMemberImpl>
    implements _$$CrewMemberImplCopyWith<$Res> {
  __$$CrewMemberImplCopyWithImpl(
    _$CrewMemberImpl _value,
    $Res Function(_$CrewMemberImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CrewMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? skills = null,
    Object? wageOrFare = null,
    Object? destinationId = freezed,
    Object? deadlineDay = freezed,
    Object? allianceId = freezed,
    Object? isDroid = null,
    Object? policeRecord = null,
  }) {
    return _then(
      _$CrewMemberImpl(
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
        role:
            null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                    as CrewRole,
        skills:
            null == skills
                ? _value._skills
                : skills // ignore: cast_nullable_to_non_nullable
                    as Map<SkillType, int>,
        wageOrFare:
            null == wageOrFare
                ? _value.wageOrFare
                : wageOrFare // ignore: cast_nullable_to_non_nullable
                    as int,
        destinationId:
            freezed == destinationId
                ? _value.destinationId
                : destinationId // ignore: cast_nullable_to_non_nullable
                    as String?,
        deadlineDay:
            freezed == deadlineDay
                ? _value.deadlineDay
                : deadlineDay // ignore: cast_nullable_to_non_nullable
                    as int?,
        allianceId:
            freezed == allianceId
                ? _value.allianceId
                : allianceId // ignore: cast_nullable_to_non_nullable
                    as String?,
        isDroid:
            null == isDroid
                ? _value.isDroid
                : isDroid // ignore: cast_nullable_to_non_nullable
                    as bool,
        policeRecord:
            null == policeRecord
                ? _value.policeRecord
                : policeRecord // ignore: cast_nullable_to_non_nullable
                    as PoliceRecord,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CrewMemberImpl implements _CrewMember {
  const _$CrewMemberImpl({
    required this.id,
    required this.name,
    required this.role,
    required final Map<SkillType, int> skills,
    required this.wageOrFare,
    this.destinationId,
    this.deadlineDay,
    this.allianceId,
    required this.isDroid,
    required this.policeRecord,
  }) : _skills = skills;

  factory _$CrewMemberImpl.fromJson(Map<String, dynamic> json) =>
      _$$CrewMemberImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final CrewRole role;
  final Map<SkillType, int> _skills;
  @override
  Map<SkillType, int> get skills {
    if (_skills is EqualUnmodifiableMapView) return _skills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_skills);
  }

  @override
  final int wageOrFare;
  @override
  final String? destinationId;
  @override
  final int? deadlineDay;
  @override
  final String? allianceId;
  @override
  final bool isDroid;
  @override
  final PoliceRecord policeRecord;

  @override
  String toString() {
    return 'CrewMember(id: $id, name: $name, role: $role, skills: $skills, wageOrFare: $wageOrFare, destinationId: $destinationId, deadlineDay: $deadlineDay, allianceId: $allianceId, isDroid: $isDroid, policeRecord: $policeRecord)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CrewMemberImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality().equals(other._skills, _skills) &&
            (identical(other.wageOrFare, wageOrFare) ||
                other.wageOrFare == wageOrFare) &&
            (identical(other.destinationId, destinationId) ||
                other.destinationId == destinationId) &&
            (identical(other.deadlineDay, deadlineDay) ||
                other.deadlineDay == deadlineDay) &&
            (identical(other.allianceId, allianceId) ||
                other.allianceId == allianceId) &&
            (identical(other.isDroid, isDroid) || other.isDroid == isDroid) &&
            (identical(other.policeRecord, policeRecord) ||
                other.policeRecord == policeRecord));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    role,
    const DeepCollectionEquality().hash(_skills),
    wageOrFare,
    destinationId,
    deadlineDay,
    allianceId,
    isDroid,
    policeRecord,
  );

  /// Create a copy of CrewMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CrewMemberImplCopyWith<_$CrewMemberImpl> get copyWith =>
      __$$CrewMemberImplCopyWithImpl<_$CrewMemberImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CrewMemberImplToJson(this);
  }
}

abstract class _CrewMember implements CrewMember {
  const factory _CrewMember({
    required final String id,
    required final String name,
    required final CrewRole role,
    required final Map<SkillType, int> skills,
    required final int wageOrFare,
    final String? destinationId,
    final int? deadlineDay,
    final String? allianceId,
    required final bool isDroid,
    required final PoliceRecord policeRecord,
  }) = _$CrewMemberImpl;

  factory _CrewMember.fromJson(Map<String, dynamic> json) =
      _$CrewMemberImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  CrewRole get role;
  @override
  Map<SkillType, int> get skills;
  @override
  int get wageOrFare;
  @override
  String? get destinationId;
  @override
  int? get deadlineDay;
  @override
  String? get allianceId;
  @override
  bool get isDroid;
  @override
  PoliceRecord get policeRecord;

  /// Create a copy of CrewMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CrewMemberImplCopyWith<_$CrewMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
