// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ship_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShipData {

 String get id; String get name; int get cargoCapacity; double get fuelCapacity; double get currentFuel; int get maxHull; int get currentHull; List<String> get equipmentIds; ShipStatus get status;
/// Create a copy of ShipData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipDataCopyWith<ShipData> get copyWith => _$ShipDataCopyWithImpl<ShipData>(this as ShipData, _$identity);

  /// Serializes this ShipData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cargoCapacity, cargoCapacity) || other.cargoCapacity == cargoCapacity)&&(identical(other.fuelCapacity, fuelCapacity) || other.fuelCapacity == fuelCapacity)&&(identical(other.currentFuel, currentFuel) || other.currentFuel == currentFuel)&&(identical(other.maxHull, maxHull) || other.maxHull == maxHull)&&(identical(other.currentHull, currentHull) || other.currentHull == currentHull)&&const DeepCollectionEquality().equals(other.equipmentIds, equipmentIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,cargoCapacity,fuelCapacity,currentFuel,maxHull,currentHull,const DeepCollectionEquality().hash(equipmentIds),status);

@override
String toString() {
  return 'ShipData(id: $id, name: $name, cargoCapacity: $cargoCapacity, fuelCapacity: $fuelCapacity, currentFuel: $currentFuel, maxHull: $maxHull, currentHull: $currentHull, equipmentIds: $equipmentIds, status: $status)';
}


}

/// @nodoc
abstract mixin class $ShipDataCopyWith<$Res>  {
  factory $ShipDataCopyWith(ShipData value, $Res Function(ShipData) _then) = _$ShipDataCopyWithImpl;
@useResult
$Res call({
 String id, String name, int cargoCapacity, double fuelCapacity, double currentFuel, int maxHull, int currentHull, List<String> equipmentIds, ShipStatus status
});




}
/// @nodoc
class _$ShipDataCopyWithImpl<$Res>
    implements $ShipDataCopyWith<$Res> {
  _$ShipDataCopyWithImpl(this._self, this._then);

  final ShipData _self;
  final $Res Function(ShipData) _then;

/// Create a copy of ShipData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? cargoCapacity = null,Object? fuelCapacity = null,Object? currentFuel = null,Object? maxHull = null,Object? currentHull = null,Object? equipmentIds = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cargoCapacity: null == cargoCapacity ? _self.cargoCapacity : cargoCapacity // ignore: cast_nullable_to_non_nullable
as int,fuelCapacity: null == fuelCapacity ? _self.fuelCapacity : fuelCapacity // ignore: cast_nullable_to_non_nullable
as double,currentFuel: null == currentFuel ? _self.currentFuel : currentFuel // ignore: cast_nullable_to_non_nullable
as double,maxHull: null == maxHull ? _self.maxHull : maxHull // ignore: cast_nullable_to_non_nullable
as int,currentHull: null == currentHull ? _self.currentHull : currentHull // ignore: cast_nullable_to_non_nullable
as int,equipmentIds: null == equipmentIds ? _self.equipmentIds : equipmentIds // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ShipData].
extension ShipDataPatterns on ShipData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipData value)  $default,){
final _that = this;
switch (_that) {
case _ShipData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipData value)?  $default,){
final _that = this;
switch (_that) {
case _ShipData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int cargoCapacity,  double fuelCapacity,  double currentFuel,  int maxHull,  int currentHull,  List<String> equipmentIds,  ShipStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipData() when $default != null:
return $default(_that.id,_that.name,_that.cargoCapacity,_that.fuelCapacity,_that.currentFuel,_that.maxHull,_that.currentHull,_that.equipmentIds,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int cargoCapacity,  double fuelCapacity,  double currentFuel,  int maxHull,  int currentHull,  List<String> equipmentIds,  ShipStatus status)  $default,) {final _that = this;
switch (_that) {
case _ShipData():
return $default(_that.id,_that.name,_that.cargoCapacity,_that.fuelCapacity,_that.currentFuel,_that.maxHull,_that.currentHull,_that.equipmentIds,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int cargoCapacity,  double fuelCapacity,  double currentFuel,  int maxHull,  int currentHull,  List<String> equipmentIds,  ShipStatus status)?  $default,) {final _that = this;
switch (_that) {
case _ShipData() when $default != null:
return $default(_that.id,_that.name,_that.cargoCapacity,_that.fuelCapacity,_that.currentFuel,_that.maxHull,_that.currentHull,_that.equipmentIds,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShipData implements ShipData {
  const _ShipData({required this.id, required this.name, required this.cargoCapacity, required this.fuelCapacity, required this.currentFuel, required this.maxHull, required this.currentHull, required final  List<String> equipmentIds, required this.status}): _equipmentIds = equipmentIds;
  factory _ShipData.fromJson(Map<String, dynamic> json) => _$ShipDataFromJson(json);

@override final  String id;
@override final  String name;
@override final  int cargoCapacity;
@override final  double fuelCapacity;
@override final  double currentFuel;
@override final  int maxHull;
@override final  int currentHull;
 final  List<String> _equipmentIds;
@override List<String> get equipmentIds {
  if (_equipmentIds is EqualUnmodifiableListView) return _equipmentIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipmentIds);
}

@override final  ShipStatus status;

/// Create a copy of ShipData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipDataCopyWith<_ShipData> get copyWith => __$ShipDataCopyWithImpl<_ShipData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShipDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cargoCapacity, cargoCapacity) || other.cargoCapacity == cargoCapacity)&&(identical(other.fuelCapacity, fuelCapacity) || other.fuelCapacity == fuelCapacity)&&(identical(other.currentFuel, currentFuel) || other.currentFuel == currentFuel)&&(identical(other.maxHull, maxHull) || other.maxHull == maxHull)&&(identical(other.currentHull, currentHull) || other.currentHull == currentHull)&&const DeepCollectionEquality().equals(other._equipmentIds, _equipmentIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,cargoCapacity,fuelCapacity,currentFuel,maxHull,currentHull,const DeepCollectionEquality().hash(_equipmentIds),status);

@override
String toString() {
  return 'ShipData(id: $id, name: $name, cargoCapacity: $cargoCapacity, fuelCapacity: $fuelCapacity, currentFuel: $currentFuel, maxHull: $maxHull, currentHull: $currentHull, equipmentIds: $equipmentIds, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ShipDataCopyWith<$Res> implements $ShipDataCopyWith<$Res> {
  factory _$ShipDataCopyWith(_ShipData value, $Res Function(_ShipData) _then) = __$ShipDataCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int cargoCapacity, double fuelCapacity, double currentFuel, int maxHull, int currentHull, List<String> equipmentIds, ShipStatus status
});




}
/// @nodoc
class __$ShipDataCopyWithImpl<$Res>
    implements _$ShipDataCopyWith<$Res> {
  __$ShipDataCopyWithImpl(this._self, this._then);

  final _ShipData _self;
  final $Res Function(_ShipData) _then;

/// Create a copy of ShipData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? cargoCapacity = null,Object? fuelCapacity = null,Object? currentFuel = null,Object? maxHull = null,Object? currentHull = null,Object? equipmentIds = null,Object? status = null,}) {
  return _then(_ShipData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cargoCapacity: null == cargoCapacity ? _self.cargoCapacity : cargoCapacity // ignore: cast_nullable_to_non_nullable
as int,fuelCapacity: null == fuelCapacity ? _self.fuelCapacity : fuelCapacity // ignore: cast_nullable_to_non_nullable
as double,currentFuel: null == currentFuel ? _self.currentFuel : currentFuel // ignore: cast_nullable_to_non_nullable
as double,maxHull: null == maxHull ? _self.maxHull : maxHull // ignore: cast_nullable_to_non_nullable
as int,currentHull: null == currentHull ? _self.currentHull : currentHull // ignore: cast_nullable_to_non_nullable
as int,equipmentIds: null == equipmentIds ? _self._equipmentIds : equipmentIds // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipStatus,
  ));
}


}

// dart format on
