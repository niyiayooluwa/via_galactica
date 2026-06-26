// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alliance_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllianceData {

 String get id; String get name; Alliance get alliance; List<String> get memberSystemIds; String get headquartersId;
/// Create a copy of AllianceData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllianceDataCopyWith<AllianceData> get copyWith => _$AllianceDataCopyWithImpl<AllianceData>(this as AllianceData, _$identity);

  /// Serializes this AllianceData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllianceData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.alliance, alliance) || other.alliance == alliance)&&const DeepCollectionEquality().equals(other.memberSystemIds, memberSystemIds)&&(identical(other.headquartersId, headquartersId) || other.headquartersId == headquartersId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,alliance,const DeepCollectionEquality().hash(memberSystemIds),headquartersId);

@override
String toString() {
  return 'AllianceData(id: $id, name: $name, alliance: $alliance, memberSystemIds: $memberSystemIds, headquartersId: $headquartersId)';
}


}

/// @nodoc
abstract mixin class $AllianceDataCopyWith<$Res>  {
  factory $AllianceDataCopyWith(AllianceData value, $Res Function(AllianceData) _then) = _$AllianceDataCopyWithImpl;
@useResult
$Res call({
 String id, String name, Alliance alliance, List<String> memberSystemIds, String headquartersId
});




}
/// @nodoc
class _$AllianceDataCopyWithImpl<$Res>
    implements $AllianceDataCopyWith<$Res> {
  _$AllianceDataCopyWithImpl(this._self, this._then);

  final AllianceData _self;
  final $Res Function(AllianceData) _then;

/// Create a copy of AllianceData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? alliance = null,Object? memberSystemIds = null,Object? headquartersId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,alliance: null == alliance ? _self.alliance : alliance // ignore: cast_nullable_to_non_nullable
as Alliance,memberSystemIds: null == memberSystemIds ? _self.memberSystemIds : memberSystemIds // ignore: cast_nullable_to_non_nullable
as List<String>,headquartersId: null == headquartersId ? _self.headquartersId : headquartersId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AllianceData].
extension AllianceDataPatterns on AllianceData {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllianceData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllianceData() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllianceData value)  $default,){
final _that = this;
switch (_that) {
case _AllianceData():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllianceData value)?  $default,){
final _that = this;
switch (_that) {
case _AllianceData() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  Alliance alliance,  List<String> memberSystemIds,  String headquartersId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllianceData() when $default != null:
return $default(_that.id,_that.name,_that.alliance,_that.memberSystemIds,_that.headquartersId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  Alliance alliance,  List<String> memberSystemIds,  String headquartersId)  $default,) {final _that = this;
switch (_that) {
case _AllianceData():
return $default(_that.id,_that.name,_that.alliance,_that.memberSystemIds,_that.headquartersId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  Alliance alliance,  List<String> memberSystemIds,  String headquartersId)?  $default,) {final _that = this;
switch (_that) {
case _AllianceData() when $default != null:
return $default(_that.id,_that.name,_that.alliance,_that.memberSystemIds,_that.headquartersId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllianceData implements AllianceData {
  const _AllianceData({required this.id, required this.name, required this.alliance, required final  List<String> memberSystemIds, required this.headquartersId}): _memberSystemIds = memberSystemIds;
  factory _AllianceData.fromJson(Map<String, dynamic> json) => _$AllianceDataFromJson(json);

@override final  String id;
@override final  String name;
@override final  Alliance alliance;
 final  List<String> _memberSystemIds;
@override List<String> get memberSystemIds {
  if (_memberSystemIds is EqualUnmodifiableListView) return _memberSystemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberSystemIds);
}

@override final  String headquartersId;

/// Create a copy of AllianceData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllianceDataCopyWith<_AllianceData> get copyWith => __$AllianceDataCopyWithImpl<_AllianceData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllianceDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllianceData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.alliance, alliance) || other.alliance == alliance)&&const DeepCollectionEquality().equals(other._memberSystemIds, _memberSystemIds)&&(identical(other.headquartersId, headquartersId) || other.headquartersId == headquartersId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,alliance,const DeepCollectionEquality().hash(_memberSystemIds),headquartersId);

@override
String toString() {
  return 'AllianceData(id: $id, name: $name, alliance: $alliance, memberSystemIds: $memberSystemIds, headquartersId: $headquartersId)';
}


}

/// @nodoc
abstract mixin class _$AllianceDataCopyWith<$Res> implements $AllianceDataCopyWith<$Res> {
  factory _$AllianceDataCopyWith(_AllianceData value, $Res Function(_AllianceData) _then) = __$AllianceDataCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, Alliance alliance, List<String> memberSystemIds, String headquartersId
});




}
/// @nodoc
class __$AllianceDataCopyWithImpl<$Res>
    implements _$AllianceDataCopyWith<$Res> {
  __$AllianceDataCopyWithImpl(this._self, this._then);

  final _AllianceData _self;
  final $Res Function(_AllianceData) _then;

/// Create a copy of AllianceData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? alliance = null,Object? memberSystemIds = null,Object? headquartersId = null,}) {
  return _then(_AllianceData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,alliance: null == alliance ? _self.alliance : alliance // ignore: cast_nullable_to_non_nullable
as Alliance,memberSystemIds: null == memberSystemIds ? _self._memberSystemIds : memberSystemIds // ignore: cast_nullable_to_non_nullable
as List<String>,headquartersId: null == headquartersId ? _self.headquartersId : headquartersId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
