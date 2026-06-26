// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentDefinition {

 String get id; String get name; int get size; int get price; EquipmentCategory get category; String get effectType; double get effectValue; String get description;
/// Create a copy of EquipmentDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentDefinitionCopyWith<EquipmentDefinition> get copyWith => _$EquipmentDefinitionCopyWithImpl<EquipmentDefinition>(this as EquipmentDefinition, _$identity);

  /// Serializes this EquipmentDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.effectType, effectType) || other.effectType == effectType)&&(identical(other.effectValue, effectValue) || other.effectValue == effectValue)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,size,price,category,effectType,effectValue,description);

@override
String toString() {
  return 'EquipmentDefinition(id: $id, name: $name, size: $size, price: $price, category: $category, effectType: $effectType, effectValue: $effectValue, description: $description)';
}


}

/// @nodoc
abstract mixin class $EquipmentDefinitionCopyWith<$Res>  {
  factory $EquipmentDefinitionCopyWith(EquipmentDefinition value, $Res Function(EquipmentDefinition) _then) = _$EquipmentDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String name, int size, int price, EquipmentCategory category, String effectType, double effectValue, String description
});




}
/// @nodoc
class _$EquipmentDefinitionCopyWithImpl<$Res>
    implements $EquipmentDefinitionCopyWith<$Res> {
  _$EquipmentDefinitionCopyWithImpl(this._self, this._then);

  final EquipmentDefinition _self;
  final $Res Function(EquipmentDefinition) _then;

/// Create a copy of EquipmentDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? size = null,Object? price = null,Object? category = null,Object? effectType = null,Object? effectValue = null,Object? description = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EquipmentCategory,effectType: null == effectType ? _self.effectType : effectType // ignore: cast_nullable_to_non_nullable
as String,effectValue: null == effectValue ? _self.effectValue : effectValue // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentDefinition].
extension EquipmentDefinitionPatterns on EquipmentDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentDefinition value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int size,  int price,  EquipmentCategory category,  String effectType,  double effectValue,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentDefinition() when $default != null:
return $default(_that.id,_that.name,_that.size,_that.price,_that.category,_that.effectType,_that.effectValue,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int size,  int price,  EquipmentCategory category,  String effectType,  double effectValue,  String description)  $default,) {final _that = this;
switch (_that) {
case _EquipmentDefinition():
return $default(_that.id,_that.name,_that.size,_that.price,_that.category,_that.effectType,_that.effectValue,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int size,  int price,  EquipmentCategory category,  String effectType,  double effectValue,  String description)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentDefinition() when $default != null:
return $default(_that.id,_that.name,_that.size,_that.price,_that.category,_that.effectType,_that.effectValue,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentDefinition implements EquipmentDefinition {
  const _EquipmentDefinition({required this.id, required this.name, required this.size, required this.price, required this.category, required this.effectType, required this.effectValue, required this.description});
  factory _EquipmentDefinition.fromJson(Map<String, dynamic> json) => _$EquipmentDefinitionFromJson(json);

@override final  String id;
@override final  String name;
@override final  int size;
@override final  int price;
@override final  EquipmentCategory category;
@override final  String effectType;
@override final  double effectValue;
@override final  String description;

/// Create a copy of EquipmentDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentDefinitionCopyWith<_EquipmentDefinition> get copyWith => __$EquipmentDefinitionCopyWithImpl<_EquipmentDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.effectType, effectType) || other.effectType == effectType)&&(identical(other.effectValue, effectValue) || other.effectValue == effectValue)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,size,price,category,effectType,effectValue,description);

@override
String toString() {
  return 'EquipmentDefinition(id: $id, name: $name, size: $size, price: $price, category: $category, effectType: $effectType, effectValue: $effectValue, description: $description)';
}


}

/// @nodoc
abstract mixin class _$EquipmentDefinitionCopyWith<$Res> implements $EquipmentDefinitionCopyWith<$Res> {
  factory _$EquipmentDefinitionCopyWith(_EquipmentDefinition value, $Res Function(_EquipmentDefinition) _then) = __$EquipmentDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int size, int price, EquipmentCategory category, String effectType, double effectValue, String description
});




}
/// @nodoc
class __$EquipmentDefinitionCopyWithImpl<$Res>
    implements _$EquipmentDefinitionCopyWith<$Res> {
  __$EquipmentDefinitionCopyWithImpl(this._self, this._then);

  final _EquipmentDefinition _self;
  final $Res Function(_EquipmentDefinition) _then;

/// Create a copy of EquipmentDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? size = null,Object? price = null,Object? category = null,Object? effectType = null,Object? effectValue = null,Object? description = null,}) {
  return _then(_EquipmentDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EquipmentCategory,effectType: null == effectType ? _self.effectType : effectType // ignore: cast_nullable_to_non_nullable
as String,effectValue: null == effectValue ? _self.effectValue : effectValue // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
