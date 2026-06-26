// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ship_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShipDefinition {

 String get id; String get name; int get cargoCapacity; double get fuelCapacity; int get maxHull; int get price;
/// Create a copy of ShipDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipDefinitionCopyWith<ShipDefinition> get copyWith => _$ShipDefinitionCopyWithImpl<ShipDefinition>(this as ShipDefinition, _$identity);

  /// Serializes this ShipDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cargoCapacity, cargoCapacity) || other.cargoCapacity == cargoCapacity)&&(identical(other.fuelCapacity, fuelCapacity) || other.fuelCapacity == fuelCapacity)&&(identical(other.maxHull, maxHull) || other.maxHull == maxHull)&&(identical(other.price, price) || other.price == price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,cargoCapacity,fuelCapacity,maxHull,price);

@override
String toString() {
  return 'ShipDefinition(id: $id, name: $name, cargoCapacity: $cargoCapacity, fuelCapacity: $fuelCapacity, maxHull: $maxHull, price: $price)';
}


}

/// @nodoc
abstract mixin class $ShipDefinitionCopyWith<$Res>  {
  factory $ShipDefinitionCopyWith(ShipDefinition value, $Res Function(ShipDefinition) _then) = _$ShipDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String name, int cargoCapacity, double fuelCapacity, int maxHull, int price
});




}
/// @nodoc
class _$ShipDefinitionCopyWithImpl<$Res>
    implements $ShipDefinitionCopyWith<$Res> {
  _$ShipDefinitionCopyWithImpl(this._self, this._then);

  final ShipDefinition _self;
  final $Res Function(ShipDefinition) _then;

/// Create a copy of ShipDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? cargoCapacity = null,Object? fuelCapacity = null,Object? maxHull = null,Object? price = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cargoCapacity: null == cargoCapacity ? _self.cargoCapacity : cargoCapacity // ignore: cast_nullable_to_non_nullable
as int,fuelCapacity: null == fuelCapacity ? _self.fuelCapacity : fuelCapacity // ignore: cast_nullable_to_non_nullable
as double,maxHull: null == maxHull ? _self.maxHull : maxHull // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShipDefinition].
extension ShipDefinitionPatterns on ShipDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipDefinition value)  $default,){
final _that = this;
switch (_that) {
case _ShipDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _ShipDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int cargoCapacity,  double fuelCapacity,  int maxHull,  int price)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipDefinition() when $default != null:
return $default(_that.id,_that.name,_that.cargoCapacity,_that.fuelCapacity,_that.maxHull,_that.price);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int cargoCapacity,  double fuelCapacity,  int maxHull,  int price)  $default,) {final _that = this;
switch (_that) {
case _ShipDefinition():
return $default(_that.id,_that.name,_that.cargoCapacity,_that.fuelCapacity,_that.maxHull,_that.price);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int cargoCapacity,  double fuelCapacity,  int maxHull,  int price)?  $default,) {final _that = this;
switch (_that) {
case _ShipDefinition() when $default != null:
return $default(_that.id,_that.name,_that.cargoCapacity,_that.fuelCapacity,_that.maxHull,_that.price);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShipDefinition implements ShipDefinition {
  const _ShipDefinition({required this.id, required this.name, required this.cargoCapacity, required this.fuelCapacity, required this.maxHull, required this.price});
  factory _ShipDefinition.fromJson(Map<String, dynamic> json) => _$ShipDefinitionFromJson(json);

@override final  String id;
@override final  String name;
@override final  int cargoCapacity;
@override final  double fuelCapacity;
@override final  int maxHull;
@override final  int price;

/// Create a copy of ShipDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipDefinitionCopyWith<_ShipDefinition> get copyWith => __$ShipDefinitionCopyWithImpl<_ShipDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShipDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cargoCapacity, cargoCapacity) || other.cargoCapacity == cargoCapacity)&&(identical(other.fuelCapacity, fuelCapacity) || other.fuelCapacity == fuelCapacity)&&(identical(other.maxHull, maxHull) || other.maxHull == maxHull)&&(identical(other.price, price) || other.price == price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,cargoCapacity,fuelCapacity,maxHull,price);

@override
String toString() {
  return 'ShipDefinition(id: $id, name: $name, cargoCapacity: $cargoCapacity, fuelCapacity: $fuelCapacity, maxHull: $maxHull, price: $price)';
}


}

/// @nodoc
abstract mixin class _$ShipDefinitionCopyWith<$Res> implements $ShipDefinitionCopyWith<$Res> {
  factory _$ShipDefinitionCopyWith(_ShipDefinition value, $Res Function(_ShipDefinition) _then) = __$ShipDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int cargoCapacity, double fuelCapacity, int maxHull, int price
});




}
/// @nodoc
class __$ShipDefinitionCopyWithImpl<$Res>
    implements _$ShipDefinitionCopyWith<$Res> {
  __$ShipDefinitionCopyWithImpl(this._self, this._then);

  final _ShipDefinition _self;
  final $Res Function(_ShipDefinition) _then;

/// Create a copy of ShipDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? cargoCapacity = null,Object? fuelCapacity = null,Object? maxHull = null,Object? price = null,}) {
  return _then(_ShipDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cargoCapacity: null == cargoCapacity ? _self.cargoCapacity : cargoCapacity // ignore: cast_nullable_to_non_nullable
as int,fuelCapacity: null == fuelCapacity ? _self.fuelCapacity : fuelCapacity // ignore: cast_nullable_to_non_nullable
as double,maxHull: null == maxHull ? _self.maxHull : maxHull // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
