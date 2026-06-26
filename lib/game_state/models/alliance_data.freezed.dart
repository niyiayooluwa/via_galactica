// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alliance_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AllianceData _$AllianceDataFromJson(Map<String, dynamic> json) {
  return _AllianceData.fromJson(json);
}

/// @nodoc
mixin _$AllianceData {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  Alliance get alliance => throw _privateConstructorUsedError;
  List<String> get memberSystemIds => throw _privateConstructorUsedError;
  String get headquartersId => throw _privateConstructorUsedError;

  /// Serializes this AllianceData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AllianceData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AllianceDataCopyWith<AllianceData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AllianceDataCopyWith<$Res> {
  factory $AllianceDataCopyWith(
    AllianceData value,
    $Res Function(AllianceData) then,
  ) = _$AllianceDataCopyWithImpl<$Res, AllianceData>;
  @useResult
  $Res call({
    String id,
    String name,
    Alliance alliance,
    List<String> memberSystemIds,
    String headquartersId,
  });
}

/// @nodoc
class _$AllianceDataCopyWithImpl<$Res, $Val extends AllianceData>
    implements $AllianceDataCopyWith<$Res> {
  _$AllianceDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AllianceData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? alliance = null,
    Object? memberSystemIds = null,
    Object? headquartersId = null,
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
            alliance:
                null == alliance
                    ? _value.alliance
                    : alliance // ignore: cast_nullable_to_non_nullable
                        as Alliance,
            memberSystemIds:
                null == memberSystemIds
                    ? _value.memberSystemIds
                    : memberSystemIds // ignore: cast_nullable_to_non_nullable
                        as List<String>,
            headquartersId:
                null == headquartersId
                    ? _value.headquartersId
                    : headquartersId // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AllianceDataImplCopyWith<$Res>
    implements $AllianceDataCopyWith<$Res> {
  factory _$$AllianceDataImplCopyWith(
    _$AllianceDataImpl value,
    $Res Function(_$AllianceDataImpl) then,
  ) = __$$AllianceDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    Alliance alliance,
    List<String> memberSystemIds,
    String headquartersId,
  });
}

/// @nodoc
class __$$AllianceDataImplCopyWithImpl<$Res>
    extends _$AllianceDataCopyWithImpl<$Res, _$AllianceDataImpl>
    implements _$$AllianceDataImplCopyWith<$Res> {
  __$$AllianceDataImplCopyWithImpl(
    _$AllianceDataImpl _value,
    $Res Function(_$AllianceDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AllianceData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? alliance = null,
    Object? memberSystemIds = null,
    Object? headquartersId = null,
  }) {
    return _then(
      _$AllianceDataImpl(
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
        alliance:
            null == alliance
                ? _value.alliance
                : alliance // ignore: cast_nullable_to_non_nullable
                    as Alliance,
        memberSystemIds:
            null == memberSystemIds
                ? _value._memberSystemIds
                : memberSystemIds // ignore: cast_nullable_to_non_nullable
                    as List<String>,
        headquartersId:
            null == headquartersId
                ? _value.headquartersId
                : headquartersId // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AllianceDataImpl implements _AllianceData {
  const _$AllianceDataImpl({
    required this.id,
    required this.name,
    required this.alliance,
    required final List<String> memberSystemIds,
    required this.headquartersId,
  }) : _memberSystemIds = memberSystemIds;

  factory _$AllianceDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AllianceDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final Alliance alliance;
  final List<String> _memberSystemIds;
  @override
  List<String> get memberSystemIds {
    if (_memberSystemIds is EqualUnmodifiableListView) return _memberSystemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_memberSystemIds);
  }

  @override
  final String headquartersId;

  @override
  String toString() {
    return 'AllianceData(id: $id, name: $name, alliance: $alliance, memberSystemIds: $memberSystemIds, headquartersId: $headquartersId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AllianceDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.alliance, alliance) ||
                other.alliance == alliance) &&
            const DeepCollectionEquality().equals(
              other._memberSystemIds,
              _memberSystemIds,
            ) &&
            (identical(other.headquartersId, headquartersId) ||
                other.headquartersId == headquartersId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    alliance,
    const DeepCollectionEquality().hash(_memberSystemIds),
    headquartersId,
  );

  /// Create a copy of AllianceData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AllianceDataImplCopyWith<_$AllianceDataImpl> get copyWith =>
      __$$AllianceDataImplCopyWithImpl<_$AllianceDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AllianceDataImplToJson(this);
  }
}

abstract class _AllianceData implements AllianceData {
  const factory _AllianceData({
    required final String id,
    required final String name,
    required final Alliance alliance,
    required final List<String> memberSystemIds,
    required final String headquartersId,
  }) = _$AllianceDataImpl;

  factory _AllianceData.fromJson(Map<String, dynamic> json) =
      _$AllianceDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  Alliance get alliance;
  @override
  List<String> get memberSystemIds;
  @override
  String get headquartersId;

  /// Create a copy of AllianceData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AllianceDataImplCopyWith<_$AllianceDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
