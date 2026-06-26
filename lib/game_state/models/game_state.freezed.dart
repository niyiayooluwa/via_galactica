// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameState {

 PlayerData get player; ShipData get ship; int get worldTime; Map<String, SystemData> get systems; Map<String, AllianceData> get alliances; Difficulty get difficulty; int get gameSeed;
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStateCopyWith<GameState> get copyWith => _$GameStateCopyWithImpl<GameState>(this as GameState, _$identity);

  /// Serializes this GameState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameState&&(identical(other.player, player) || other.player == player)&&(identical(other.ship, ship) || other.ship == ship)&&(identical(other.worldTime, worldTime) || other.worldTime == worldTime)&&const DeepCollectionEquality().equals(other.systems, systems)&&const DeepCollectionEquality().equals(other.alliances, alliances)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.gameSeed, gameSeed) || other.gameSeed == gameSeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,player,ship,worldTime,const DeepCollectionEquality().hash(systems),const DeepCollectionEquality().hash(alliances),difficulty,gameSeed);

@override
String toString() {
  return 'GameState(player: $player, ship: $ship, worldTime: $worldTime, systems: $systems, alliances: $alliances, difficulty: $difficulty, gameSeed: $gameSeed)';
}


}

/// @nodoc
abstract mixin class $GameStateCopyWith<$Res>  {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) _then) = _$GameStateCopyWithImpl;
@useResult
$Res call({
 PlayerData player, ShipData ship, int worldTime, Map<String, SystemData> systems, Map<String, AllianceData> alliances, Difficulty difficulty, int gameSeed
});


$PlayerDataCopyWith<$Res> get player;$ShipDataCopyWith<$Res> get ship;

}
/// @nodoc
class _$GameStateCopyWithImpl<$Res>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._self, this._then);

  final GameState _self;
  final $Res Function(GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? player = null,Object? ship = null,Object? worldTime = null,Object? systems = null,Object? alliances = null,Object? difficulty = null,Object? gameSeed = null,}) {
  return _then(_self.copyWith(
player: null == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as PlayerData,ship: null == ship ? _self.ship : ship // ignore: cast_nullable_to_non_nullable
as ShipData,worldTime: null == worldTime ? _self.worldTime : worldTime // ignore: cast_nullable_to_non_nullable
as int,systems: null == systems ? _self.systems : systems // ignore: cast_nullable_to_non_nullable
as Map<String, SystemData>,alliances: null == alliances ? _self.alliances : alliances // ignore: cast_nullable_to_non_nullable
as Map<String, AllianceData>,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,gameSeed: null == gameSeed ? _self.gameSeed : gameSeed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayerDataCopyWith<$Res> get player {
  
  return $PlayerDataCopyWith<$Res>(_self.player, (value) {
    return _then(_self.copyWith(player: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipDataCopyWith<$Res> get ship {
  
  return $ShipDataCopyWith<$Res>(_self.ship, (value) {
    return _then(_self.copyWith(ship: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameState].
extension GameStatePatterns on GameState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameState value)  $default,){
final _that = this;
switch (_that) {
case _GameState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameState value)?  $default,){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlayerData player,  ShipData ship,  int worldTime,  Map<String, SystemData> systems,  Map<String, AllianceData> alliances,  Difficulty difficulty,  int gameSeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.player,_that.ship,_that.worldTime,_that.systems,_that.alliances,_that.difficulty,_that.gameSeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlayerData player,  ShipData ship,  int worldTime,  Map<String, SystemData> systems,  Map<String, AllianceData> alliances,  Difficulty difficulty,  int gameSeed)  $default,) {final _that = this;
switch (_that) {
case _GameState():
return $default(_that.player,_that.ship,_that.worldTime,_that.systems,_that.alliances,_that.difficulty,_that.gameSeed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlayerData player,  ShipData ship,  int worldTime,  Map<String, SystemData> systems,  Map<String, AllianceData> alliances,  Difficulty difficulty,  int gameSeed)?  $default,) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.player,_that.ship,_that.worldTime,_that.systems,_that.alliances,_that.difficulty,_that.gameSeed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameState implements GameState {
  const _GameState({required this.player, required this.ship, required this.worldTime, required final  Map<String, SystemData> systems, required final  Map<String, AllianceData> alliances, required this.difficulty, required this.gameSeed}): _systems = systems,_alliances = alliances;
  factory _GameState.fromJson(Map<String, dynamic> json) => _$GameStateFromJson(json);

@override final  PlayerData player;
@override final  ShipData ship;
@override final  int worldTime;
 final  Map<String, SystemData> _systems;
@override Map<String, SystemData> get systems {
  if (_systems is EqualUnmodifiableMapView) return _systems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_systems);
}

 final  Map<String, AllianceData> _alliances;
@override Map<String, AllianceData> get alliances {
  if (_alliances is EqualUnmodifiableMapView) return _alliances;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_alliances);
}

@override final  Difficulty difficulty;
@override final  int gameSeed;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStateCopyWith<_GameState> get copyWith => __$GameStateCopyWithImpl<_GameState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameState&&(identical(other.player, player) || other.player == player)&&(identical(other.ship, ship) || other.ship == ship)&&(identical(other.worldTime, worldTime) || other.worldTime == worldTime)&&const DeepCollectionEquality().equals(other._systems, _systems)&&const DeepCollectionEquality().equals(other._alliances, _alliances)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.gameSeed, gameSeed) || other.gameSeed == gameSeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,player,ship,worldTime,const DeepCollectionEquality().hash(_systems),const DeepCollectionEquality().hash(_alliances),difficulty,gameSeed);

@override
String toString() {
  return 'GameState(player: $player, ship: $ship, worldTime: $worldTime, systems: $systems, alliances: $alliances, difficulty: $difficulty, gameSeed: $gameSeed)';
}


}

/// @nodoc
abstract mixin class _$GameStateCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory _$GameStateCopyWith(_GameState value, $Res Function(_GameState) _then) = __$GameStateCopyWithImpl;
@override @useResult
$Res call({
 PlayerData player, ShipData ship, int worldTime, Map<String, SystemData> systems, Map<String, AllianceData> alliances, Difficulty difficulty, int gameSeed
});


@override $PlayerDataCopyWith<$Res> get player;@override $ShipDataCopyWith<$Res> get ship;

}
/// @nodoc
class __$GameStateCopyWithImpl<$Res>
    implements _$GameStateCopyWith<$Res> {
  __$GameStateCopyWithImpl(this._self, this._then);

  final _GameState _self;
  final $Res Function(_GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? player = null,Object? ship = null,Object? worldTime = null,Object? systems = null,Object? alliances = null,Object? difficulty = null,Object? gameSeed = null,}) {
  return _then(_GameState(
player: null == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as PlayerData,ship: null == ship ? _self.ship : ship // ignore: cast_nullable_to_non_nullable
as ShipData,worldTime: null == worldTime ? _self.worldTime : worldTime // ignore: cast_nullable_to_non_nullable
as int,systems: null == systems ? _self._systems : systems // ignore: cast_nullable_to_non_nullable
as Map<String, SystemData>,alliances: null == alliances ? _self._alliances : alliances // ignore: cast_nullable_to_non_nullable
as Map<String, AllianceData>,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,gameSeed: null == gameSeed ? _self.gameSeed : gameSeed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayerDataCopyWith<$Res> get player {
  
  return $PlayerDataCopyWith<$Res>(_self.player, (value) {
    return _then(_self.copyWith(player: value));
  });
}/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipDataCopyWith<$Res> get ship {
  
  return $ShipDataCopyWith<$Res>(_self.ship, (value) {
    return _then(_self.copyWith(ship: value));
  });
}
}

// dart format on
