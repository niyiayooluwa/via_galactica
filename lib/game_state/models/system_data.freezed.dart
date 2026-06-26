// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SystemData {

 String get id; String get name; double get x; double get y; double get wealth; double get security; Government get government; SystemStatus get status; StormFrequency get stormFrequency; Map<String, double> get demandMap; Map<String, double> get supplyMap; List<String> get neighbourIds; String? get allianceId; int? get lastVisited;
/// Create a copy of SystemData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SystemDataCopyWith<SystemData> get copyWith => _$SystemDataCopyWithImpl<SystemData>(this as SystemData, _$identity);

  /// Serializes this SystemData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SystemData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.wealth, wealth) || other.wealth == wealth)&&(identical(other.security, security) || other.security == security)&&(identical(other.government, government) || other.government == government)&&(identical(other.status, status) || other.status == status)&&(identical(other.stormFrequency, stormFrequency) || other.stormFrequency == stormFrequency)&&const DeepCollectionEquality().equals(other.demandMap, demandMap)&&const DeepCollectionEquality().equals(other.supplyMap, supplyMap)&&const DeepCollectionEquality().equals(other.neighbourIds, neighbourIds)&&(identical(other.allianceId, allianceId) || other.allianceId == allianceId)&&(identical(other.lastVisited, lastVisited) || other.lastVisited == lastVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,x,y,wealth,security,government,status,stormFrequency,const DeepCollectionEquality().hash(demandMap),const DeepCollectionEquality().hash(supplyMap),const DeepCollectionEquality().hash(neighbourIds),allianceId,lastVisited);

@override
String toString() {
  return 'SystemData(id: $id, name: $name, x: $x, y: $y, wealth: $wealth, security: $security, government: $government, status: $status, stormFrequency: $stormFrequency, demandMap: $demandMap, supplyMap: $supplyMap, neighbourIds: $neighbourIds, allianceId: $allianceId, lastVisited: $lastVisited)';
}


}

/// @nodoc
abstract mixin class $SystemDataCopyWith<$Res>  {
  factory $SystemDataCopyWith(SystemData value, $Res Function(SystemData) _then) = _$SystemDataCopyWithImpl;
@useResult
$Res call({
 String id, String name, double x, double y, double wealth, double security, Government government, SystemStatus status, StormFrequency stormFrequency, Map<String, double> demandMap, Map<String, double> supplyMap, List<String> neighbourIds, String? allianceId, int? lastVisited
});




}
/// @nodoc
class _$SystemDataCopyWithImpl<$Res>
    implements $SystemDataCopyWith<$Res> {
  _$SystemDataCopyWithImpl(this._self, this._then);

  final SystemData _self;
  final $Res Function(SystemData) _then;

/// Create a copy of SystemData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? x = null,Object? y = null,Object? wealth = null,Object? security = null,Object? government = null,Object? status = null,Object? stormFrequency = null,Object? demandMap = null,Object? supplyMap = null,Object? neighbourIds = null,Object? allianceId = freezed,Object? lastVisited = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,wealth: null == wealth ? _self.wealth : wealth // ignore: cast_nullable_to_non_nullable
as double,security: null == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as double,government: null == government ? _self.government : government // ignore: cast_nullable_to_non_nullable
as Government,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SystemStatus,stormFrequency: null == stormFrequency ? _self.stormFrequency : stormFrequency // ignore: cast_nullable_to_non_nullable
as StormFrequency,demandMap: null == demandMap ? _self.demandMap : demandMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>,supplyMap: null == supplyMap ? _self.supplyMap : supplyMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>,neighbourIds: null == neighbourIds ? _self.neighbourIds : neighbourIds // ignore: cast_nullable_to_non_nullable
as List<String>,allianceId: freezed == allianceId ? _self.allianceId : allianceId // ignore: cast_nullable_to_non_nullable
as String?,lastVisited: freezed == lastVisited ? _self.lastVisited : lastVisited // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SystemData].
extension SystemDataPatterns on SystemData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SystemData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SystemData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SystemData value)  $default,){
final _that = this;
switch (_that) {
case _SystemData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SystemData value)?  $default,){
final _that = this;
switch (_that) {
case _SystemData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double x,  double y,  double wealth,  double security,  Government government,  SystemStatus status,  StormFrequency stormFrequency,  Map<String, double> demandMap,  Map<String, double> supplyMap,  List<String> neighbourIds,  String? allianceId,  int? lastVisited)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SystemData() when $default != null:
return $default(_that.id,_that.name,_that.x,_that.y,_that.wealth,_that.security,_that.government,_that.status,_that.stormFrequency,_that.demandMap,_that.supplyMap,_that.neighbourIds,_that.allianceId,_that.lastVisited);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double x,  double y,  double wealth,  double security,  Government government,  SystemStatus status,  StormFrequency stormFrequency,  Map<String, double> demandMap,  Map<String, double> supplyMap,  List<String> neighbourIds,  String? allianceId,  int? lastVisited)  $default,) {final _that = this;
switch (_that) {
case _SystemData():
return $default(_that.id,_that.name,_that.x,_that.y,_that.wealth,_that.security,_that.government,_that.status,_that.stormFrequency,_that.demandMap,_that.supplyMap,_that.neighbourIds,_that.allianceId,_that.lastVisited);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double x,  double y,  double wealth,  double security,  Government government,  SystemStatus status,  StormFrequency stormFrequency,  Map<String, double> demandMap,  Map<String, double> supplyMap,  List<String> neighbourIds,  String? allianceId,  int? lastVisited)?  $default,) {final _that = this;
switch (_that) {
case _SystemData() when $default != null:
return $default(_that.id,_that.name,_that.x,_that.y,_that.wealth,_that.security,_that.government,_that.status,_that.stormFrequency,_that.demandMap,_that.supplyMap,_that.neighbourIds,_that.allianceId,_that.lastVisited);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SystemData implements SystemData {
  const _SystemData({required this.id, required this.name, required this.x, required this.y, required this.wealth, required this.security, required this.government, required this.status, required this.stormFrequency, required final  Map<String, double> demandMap, required final  Map<String, double> supplyMap, required final  List<String> neighbourIds, this.allianceId, this.lastVisited}): _demandMap = demandMap,_supplyMap = supplyMap,_neighbourIds = neighbourIds;
  factory _SystemData.fromJson(Map<String, dynamic> json) => _$SystemDataFromJson(json);

@override final  String id;
@override final  String name;
@override final  double x;
@override final  double y;
@override final  double wealth;
@override final  double security;
@override final  Government government;
@override final  SystemStatus status;
@override final  StormFrequency stormFrequency;
 final  Map<String, double> _demandMap;
@override Map<String, double> get demandMap {
  if (_demandMap is EqualUnmodifiableMapView) return _demandMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_demandMap);
}

 final  Map<String, double> _supplyMap;
@override Map<String, double> get supplyMap {
  if (_supplyMap is EqualUnmodifiableMapView) return _supplyMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_supplyMap);
}

 final  List<String> _neighbourIds;
@override List<String> get neighbourIds {
  if (_neighbourIds is EqualUnmodifiableListView) return _neighbourIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_neighbourIds);
}

@override final  String? allianceId;
@override final  int? lastVisited;

/// Create a copy of SystemData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SystemDataCopyWith<_SystemData> get copyWith => __$SystemDataCopyWithImpl<_SystemData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SystemDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SystemData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.wealth, wealth) || other.wealth == wealth)&&(identical(other.security, security) || other.security == security)&&(identical(other.government, government) || other.government == government)&&(identical(other.status, status) || other.status == status)&&(identical(other.stormFrequency, stormFrequency) || other.stormFrequency == stormFrequency)&&const DeepCollectionEquality().equals(other._demandMap, _demandMap)&&const DeepCollectionEquality().equals(other._supplyMap, _supplyMap)&&const DeepCollectionEquality().equals(other._neighbourIds, _neighbourIds)&&(identical(other.allianceId, allianceId) || other.allianceId == allianceId)&&(identical(other.lastVisited, lastVisited) || other.lastVisited == lastVisited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,x,y,wealth,security,government,status,stormFrequency,const DeepCollectionEquality().hash(_demandMap),const DeepCollectionEquality().hash(_supplyMap),const DeepCollectionEquality().hash(_neighbourIds),allianceId,lastVisited);

@override
String toString() {
  return 'SystemData(id: $id, name: $name, x: $x, y: $y, wealth: $wealth, security: $security, government: $government, status: $status, stormFrequency: $stormFrequency, demandMap: $demandMap, supplyMap: $supplyMap, neighbourIds: $neighbourIds, allianceId: $allianceId, lastVisited: $lastVisited)';
}


}

/// @nodoc
abstract mixin class _$SystemDataCopyWith<$Res> implements $SystemDataCopyWith<$Res> {
  factory _$SystemDataCopyWith(_SystemData value, $Res Function(_SystemData) _then) = __$SystemDataCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double x, double y, double wealth, double security, Government government, SystemStatus status, StormFrequency stormFrequency, Map<String, double> demandMap, Map<String, double> supplyMap, List<String> neighbourIds, String? allianceId, int? lastVisited
});




}
/// @nodoc
class __$SystemDataCopyWithImpl<$Res>
    implements _$SystemDataCopyWith<$Res> {
  __$SystemDataCopyWithImpl(this._self, this._then);

  final _SystemData _self;
  final $Res Function(_SystemData) _then;

/// Create a copy of SystemData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? x = null,Object? y = null,Object? wealth = null,Object? security = null,Object? government = null,Object? status = null,Object? stormFrequency = null,Object? demandMap = null,Object? supplyMap = null,Object? neighbourIds = null,Object? allianceId = freezed,Object? lastVisited = freezed,}) {
  return _then(_SystemData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,wealth: null == wealth ? _self.wealth : wealth // ignore: cast_nullable_to_non_nullable
as double,security: null == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as double,government: null == government ? _self.government : government // ignore: cast_nullable_to_non_nullable
as Government,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SystemStatus,stormFrequency: null == stormFrequency ? _self.stormFrequency : stormFrequency // ignore: cast_nullable_to_non_nullable
as StormFrequency,demandMap: null == demandMap ? _self._demandMap : demandMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>,supplyMap: null == supplyMap ? _self._supplyMap : supplyMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>,neighbourIds: null == neighbourIds ? _self._neighbourIds : neighbourIds // ignore: cast_nullable_to_non_nullable
as List<String>,allianceId: freezed == allianceId ? _self.allianceId : allianceId // ignore: cast_nullable_to_non_nullable
as String?,lastVisited: freezed == lastVisited ? _self.lastVisited : lastVisited // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
