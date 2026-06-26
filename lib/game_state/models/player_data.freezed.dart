// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayerData {

 int get credits; String get shipId; String get currentSystemId; Map<String, int> get cargoHold; Map<SkillType, int> get skills; Map<String, PoliceRecord> get policeRecords; Map<String, Map<String, int>> get warehouseHolds; int get startingCredits;
/// Create a copy of PlayerData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerDataCopyWith<PlayerData> get copyWith => _$PlayerDataCopyWithImpl<PlayerData>(this as PlayerData, _$identity);

  /// Serializes this PlayerData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerData&&(identical(other.credits, credits) || other.credits == credits)&&(identical(other.shipId, shipId) || other.shipId == shipId)&&(identical(other.currentSystemId, currentSystemId) || other.currentSystemId == currentSystemId)&&const DeepCollectionEquality().equals(other.cargoHold, cargoHold)&&const DeepCollectionEquality().equals(other.skills, skills)&&const DeepCollectionEquality().equals(other.policeRecords, policeRecords)&&const DeepCollectionEquality().equals(other.warehouseHolds, warehouseHolds)&&(identical(other.startingCredits, startingCredits) || other.startingCredits == startingCredits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,credits,shipId,currentSystemId,const DeepCollectionEquality().hash(cargoHold),const DeepCollectionEquality().hash(skills),const DeepCollectionEquality().hash(policeRecords),const DeepCollectionEquality().hash(warehouseHolds),startingCredits);

@override
String toString() {
  return 'PlayerData(credits: $credits, shipId: $shipId, currentSystemId: $currentSystemId, cargoHold: $cargoHold, skills: $skills, policeRecords: $policeRecords, warehouseHolds: $warehouseHolds, startingCredits: $startingCredits)';
}


}

/// @nodoc
abstract mixin class $PlayerDataCopyWith<$Res>  {
  factory $PlayerDataCopyWith(PlayerData value, $Res Function(PlayerData) _then) = _$PlayerDataCopyWithImpl;
@useResult
$Res call({
 int credits, String shipId, String currentSystemId, Map<String, int> cargoHold, Map<SkillType, int> skills, Map<String, PoliceRecord> policeRecords, Map<String, Map<String, int>> warehouseHolds, int startingCredits
});




}
/// @nodoc
class _$PlayerDataCopyWithImpl<$Res>
    implements $PlayerDataCopyWith<$Res> {
  _$PlayerDataCopyWithImpl(this._self, this._then);

  final PlayerData _self;
  final $Res Function(PlayerData) _then;

/// Create a copy of PlayerData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? credits = null,Object? shipId = null,Object? currentSystemId = null,Object? cargoHold = null,Object? skills = null,Object? policeRecords = null,Object? warehouseHolds = null,Object? startingCredits = null,}) {
  return _then(_self.copyWith(
credits: null == credits ? _self.credits : credits // ignore: cast_nullable_to_non_nullable
as int,shipId: null == shipId ? _self.shipId : shipId // ignore: cast_nullable_to_non_nullable
as String,currentSystemId: null == currentSystemId ? _self.currentSystemId : currentSystemId // ignore: cast_nullable_to_non_nullable
as String,cargoHold: null == cargoHold ? _self.cargoHold : cargoHold // ignore: cast_nullable_to_non_nullable
as Map<String, int>,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as Map<SkillType, int>,policeRecords: null == policeRecords ? _self.policeRecords : policeRecords // ignore: cast_nullable_to_non_nullable
as Map<String, PoliceRecord>,warehouseHolds: null == warehouseHolds ? _self.warehouseHolds : warehouseHolds // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, int>>,startingCredits: null == startingCredits ? _self.startingCredits : startingCredits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerData].
extension PlayerDataPatterns on PlayerData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerData value)  $default,){
final _that = this;
switch (_that) {
case _PlayerData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerData value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int credits,  String shipId,  String currentSystemId,  Map<String, int> cargoHold,  Map<SkillType, int> skills,  Map<String, PoliceRecord> policeRecords,  Map<String, Map<String, int>> warehouseHolds,  int startingCredits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerData() when $default != null:
return $default(_that.credits,_that.shipId,_that.currentSystemId,_that.cargoHold,_that.skills,_that.policeRecords,_that.warehouseHolds,_that.startingCredits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int credits,  String shipId,  String currentSystemId,  Map<String, int> cargoHold,  Map<SkillType, int> skills,  Map<String, PoliceRecord> policeRecords,  Map<String, Map<String, int>> warehouseHolds,  int startingCredits)  $default,) {final _that = this;
switch (_that) {
case _PlayerData():
return $default(_that.credits,_that.shipId,_that.currentSystemId,_that.cargoHold,_that.skills,_that.policeRecords,_that.warehouseHolds,_that.startingCredits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int credits,  String shipId,  String currentSystemId,  Map<String, int> cargoHold,  Map<SkillType, int> skills,  Map<String, PoliceRecord> policeRecords,  Map<String, Map<String, int>> warehouseHolds,  int startingCredits)?  $default,) {final _that = this;
switch (_that) {
case _PlayerData() when $default != null:
return $default(_that.credits,_that.shipId,_that.currentSystemId,_that.cargoHold,_that.skills,_that.policeRecords,_that.warehouseHolds,_that.startingCredits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayerData implements PlayerData {
  const _PlayerData({required this.credits, required this.shipId, required this.currentSystemId, required final  Map<String, int> cargoHold, required final  Map<SkillType, int> skills, required final  Map<String, PoliceRecord> policeRecords, required final  Map<String, Map<String, int>> warehouseHolds, required this.startingCredits}): _cargoHold = cargoHold,_skills = skills,_policeRecords = policeRecords,_warehouseHolds = warehouseHolds;
  factory _PlayerData.fromJson(Map<String, dynamic> json) => _$PlayerDataFromJson(json);

@override final  int credits;
@override final  String shipId;
@override final  String currentSystemId;
 final  Map<String, int> _cargoHold;
@override Map<String, int> get cargoHold {
  if (_cargoHold is EqualUnmodifiableMapView) return _cargoHold;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_cargoHold);
}

 final  Map<SkillType, int> _skills;
@override Map<SkillType, int> get skills {
  if (_skills is EqualUnmodifiableMapView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skills);
}

 final  Map<String, PoliceRecord> _policeRecords;
@override Map<String, PoliceRecord> get policeRecords {
  if (_policeRecords is EqualUnmodifiableMapView) return _policeRecords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_policeRecords);
}

 final  Map<String, Map<String, int>> _warehouseHolds;
@override Map<String, Map<String, int>> get warehouseHolds {
  if (_warehouseHolds is EqualUnmodifiableMapView) return _warehouseHolds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_warehouseHolds);
}

@override final  int startingCredits;

/// Create a copy of PlayerData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerDataCopyWith<_PlayerData> get copyWith => __$PlayerDataCopyWithImpl<_PlayerData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayerDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerData&&(identical(other.credits, credits) || other.credits == credits)&&(identical(other.shipId, shipId) || other.shipId == shipId)&&(identical(other.currentSystemId, currentSystemId) || other.currentSystemId == currentSystemId)&&const DeepCollectionEquality().equals(other._cargoHold, _cargoHold)&&const DeepCollectionEquality().equals(other._skills, _skills)&&const DeepCollectionEquality().equals(other._policeRecords, _policeRecords)&&const DeepCollectionEquality().equals(other._warehouseHolds, _warehouseHolds)&&(identical(other.startingCredits, startingCredits) || other.startingCredits == startingCredits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,credits,shipId,currentSystemId,const DeepCollectionEquality().hash(_cargoHold),const DeepCollectionEquality().hash(_skills),const DeepCollectionEquality().hash(_policeRecords),const DeepCollectionEquality().hash(_warehouseHolds),startingCredits);

@override
String toString() {
  return 'PlayerData(credits: $credits, shipId: $shipId, currentSystemId: $currentSystemId, cargoHold: $cargoHold, skills: $skills, policeRecords: $policeRecords, warehouseHolds: $warehouseHolds, startingCredits: $startingCredits)';
}


}

/// @nodoc
abstract mixin class _$PlayerDataCopyWith<$Res> implements $PlayerDataCopyWith<$Res> {
  factory _$PlayerDataCopyWith(_PlayerData value, $Res Function(_PlayerData) _then) = __$PlayerDataCopyWithImpl;
@override @useResult
$Res call({
 int credits, String shipId, String currentSystemId, Map<String, int> cargoHold, Map<SkillType, int> skills, Map<String, PoliceRecord> policeRecords, Map<String, Map<String, int>> warehouseHolds, int startingCredits
});




}
/// @nodoc
class __$PlayerDataCopyWithImpl<$Res>
    implements _$PlayerDataCopyWith<$Res> {
  __$PlayerDataCopyWithImpl(this._self, this._then);

  final _PlayerData _self;
  final $Res Function(_PlayerData) _then;

/// Create a copy of PlayerData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? credits = null,Object? shipId = null,Object? currentSystemId = null,Object? cargoHold = null,Object? skills = null,Object? policeRecords = null,Object? warehouseHolds = null,Object? startingCredits = null,}) {
  return _then(_PlayerData(
credits: null == credits ? _self.credits : credits // ignore: cast_nullable_to_non_nullable
as int,shipId: null == shipId ? _self.shipId : shipId // ignore: cast_nullable_to_non_nullable
as String,currentSystemId: null == currentSystemId ? _self.currentSystemId : currentSystemId // ignore: cast_nullable_to_non_nullable
as String,cargoHold: null == cargoHold ? _self._cargoHold : cargoHold // ignore: cast_nullable_to_non_nullable
as Map<String, int>,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as Map<SkillType, int>,policeRecords: null == policeRecords ? _self._policeRecords : policeRecords // ignore: cast_nullable_to_non_nullable
as Map<String, PoliceRecord>,warehouseHolds: null == warehouseHolds ? _self._warehouseHolds : warehouseHolds // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, int>>,startingCredits: null == startingCredits ? _self.startingCredits : startingCredits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
