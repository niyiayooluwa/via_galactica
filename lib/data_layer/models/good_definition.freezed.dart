// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'good_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoodDefinition {

 String get id; String get name; int get basePrice; double get volatility; Map<String, GoodLegalStatus> get legalStatus;
/// Create a copy of GoodDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoodDefinitionCopyWith<GoodDefinition> get copyWith => _$GoodDefinitionCopyWithImpl<GoodDefinition>(this as GoodDefinition, _$identity);

  /// Serializes this GoodDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoodDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.volatility, volatility) || other.volatility == volatility)&&const DeepCollectionEquality().equals(other.legalStatus, legalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,basePrice,volatility,const DeepCollectionEquality().hash(legalStatus));

@override
String toString() {
  return 'GoodDefinition(id: $id, name: $name, basePrice: $basePrice, volatility: $volatility, legalStatus: $legalStatus)';
}


}

/// @nodoc
abstract mixin class $GoodDefinitionCopyWith<$Res>  {
  factory $GoodDefinitionCopyWith(GoodDefinition value, $Res Function(GoodDefinition) _then) = _$GoodDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String name, int basePrice, double volatility, Map<String, GoodLegalStatus> legalStatus
});




}
/// @nodoc
class _$GoodDefinitionCopyWithImpl<$Res>
    implements $GoodDefinitionCopyWith<$Res> {
  _$GoodDefinitionCopyWithImpl(this._self, this._then);

  final GoodDefinition _self;
  final $Res Function(GoodDefinition) _then;

/// Create a copy of GoodDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? basePrice = null,Object? volatility = null,Object? legalStatus = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as int,volatility: null == volatility ? _self.volatility : volatility // ignore: cast_nullable_to_non_nullable
as double,legalStatus: null == legalStatus ? _self.legalStatus : legalStatus // ignore: cast_nullable_to_non_nullable
as Map<String, GoodLegalStatus>,
  ));
}

}


/// Adds pattern-matching-related methods to [GoodDefinition].
extension GoodDefinitionPatterns on GoodDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoodDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoodDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoodDefinition value)  $default,){
final _that = this;
switch (_that) {
case _GoodDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoodDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _GoodDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int basePrice,  double volatility,  Map<String, GoodLegalStatus> legalStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoodDefinition() when $default != null:
return $default(_that.id,_that.name,_that.basePrice,_that.volatility,_that.legalStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int basePrice,  double volatility,  Map<String, GoodLegalStatus> legalStatus)  $default,) {final _that = this;
switch (_that) {
case _GoodDefinition():
return $default(_that.id,_that.name,_that.basePrice,_that.volatility,_that.legalStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int basePrice,  double volatility,  Map<String, GoodLegalStatus> legalStatus)?  $default,) {final _that = this;
switch (_that) {
case _GoodDefinition() when $default != null:
return $default(_that.id,_that.name,_that.basePrice,_that.volatility,_that.legalStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoodDefinition implements GoodDefinition {
  const _GoodDefinition({required this.id, required this.name, required this.basePrice, required this.volatility, required final  Map<String, GoodLegalStatus> legalStatus}): _legalStatus = legalStatus;
  factory _GoodDefinition.fromJson(Map<String, dynamic> json) => _$GoodDefinitionFromJson(json);

@override final  String id;
@override final  String name;
@override final  int basePrice;
@override final  double volatility;
 final  Map<String, GoodLegalStatus> _legalStatus;
@override Map<String, GoodLegalStatus> get legalStatus {
  if (_legalStatus is EqualUnmodifiableMapView) return _legalStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_legalStatus);
}


/// Create a copy of GoodDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoodDefinitionCopyWith<_GoodDefinition> get copyWith => __$GoodDefinitionCopyWithImpl<_GoodDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoodDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoodDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.volatility, volatility) || other.volatility == volatility)&&const DeepCollectionEquality().equals(other._legalStatus, _legalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,basePrice,volatility,const DeepCollectionEquality().hash(_legalStatus));

@override
String toString() {
  return 'GoodDefinition(id: $id, name: $name, basePrice: $basePrice, volatility: $volatility, legalStatus: $legalStatus)';
}


}

/// @nodoc
abstract mixin class _$GoodDefinitionCopyWith<$Res> implements $GoodDefinitionCopyWith<$Res> {
  factory _$GoodDefinitionCopyWith(_GoodDefinition value, $Res Function(_GoodDefinition) _then) = __$GoodDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int basePrice, double volatility, Map<String, GoodLegalStatus> legalStatus
});




}
/// @nodoc
class __$GoodDefinitionCopyWithImpl<$Res>
    implements _$GoodDefinitionCopyWith<$Res> {
  __$GoodDefinitionCopyWithImpl(this._self, this._then);

  final _GoodDefinition _self;
  final $Res Function(_GoodDefinition) _then;

/// Create a copy of GoodDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? basePrice = null,Object? volatility = null,Object? legalStatus = null,}) {
  return _then(_GoodDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as int,volatility: null == volatility ? _self.volatility : volatility // ignore: cast_nullable_to_non_nullable
as double,legalStatus: null == legalStatus ? _self._legalStatus : legalStatus // ignore: cast_nullable_to_non_nullable
as Map<String, GoodLegalStatus>,
  ));
}


}

// dart format on
