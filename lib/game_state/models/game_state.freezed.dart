// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GameState _$GameStateFromJson(Map<String, dynamic> json) {
  return _GameState.fromJson(json);
}

/// @nodoc
mixin _$GameState {
  PlayerData get player => throw _privateConstructorUsedError;
  ShipData get ship => throw _privateConstructorUsedError;
  int get worldTime => throw _privateConstructorUsedError;
  Map<String, SystemData> get systems => throw _privateConstructorUsedError;
  Map<String, AllianceData> get alliances => throw _privateConstructorUsedError;
  Difficulty get difficulty => throw _privateConstructorUsedError;
  int get gameSeed => throw _privateConstructorUsedError;
  List<GameMessage> get messages => throw _privateConstructorUsedError;
  FinanceData get finance => throw _privateConstructorUsedError;
  List<CrewMember> get crew => throw _privateConstructorUsedError;

  /// Serializes this GameState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameStateCopyWith<GameState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStateCopyWith<$Res> {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) then) =
      _$GameStateCopyWithImpl<$Res, GameState>;
  @useResult
  $Res call({
    PlayerData player,
    ShipData ship,
    int worldTime,
    Map<String, SystemData> systems,
    Map<String, AllianceData> alliances,
    Difficulty difficulty,
    int gameSeed,
    List<GameMessage> messages,
    FinanceData finance,
    List<CrewMember> crew,
  });

  $PlayerDataCopyWith<$Res> get player;
  $ShipDataCopyWith<$Res> get ship;
  $FinanceDataCopyWith<$Res> get finance;
}

/// @nodoc
class _$GameStateCopyWithImpl<$Res, $Val extends GameState>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
    Object? ship = null,
    Object? worldTime = null,
    Object? systems = null,
    Object? alliances = null,
    Object? difficulty = null,
    Object? gameSeed = null,
    Object? messages = null,
    Object? finance = null,
    Object? crew = null,
  }) {
    return _then(
      _value.copyWith(
            player:
                null == player
                    ? _value.player
                    : player // ignore: cast_nullable_to_non_nullable
                        as PlayerData,
            ship:
                null == ship
                    ? _value.ship
                    : ship // ignore: cast_nullable_to_non_nullable
                        as ShipData,
            worldTime:
                null == worldTime
                    ? _value.worldTime
                    : worldTime // ignore: cast_nullable_to_non_nullable
                        as int,
            systems:
                null == systems
                    ? _value.systems
                    : systems // ignore: cast_nullable_to_non_nullable
                        as Map<String, SystemData>,
            alliances:
                null == alliances
                    ? _value.alliances
                    : alliances // ignore: cast_nullable_to_non_nullable
                        as Map<String, AllianceData>,
            difficulty:
                null == difficulty
                    ? _value.difficulty
                    : difficulty // ignore: cast_nullable_to_non_nullable
                        as Difficulty,
            gameSeed:
                null == gameSeed
                    ? _value.gameSeed
                    : gameSeed // ignore: cast_nullable_to_non_nullable
                        as int,
            messages:
                null == messages
                    ? _value.messages
                    : messages // ignore: cast_nullable_to_non_nullable
                        as List<GameMessage>,
            finance:
                null == finance
                    ? _value.finance
                    : finance // ignore: cast_nullable_to_non_nullable
                        as FinanceData,
            crew:
                null == crew
                    ? _value.crew
                    : crew // ignore: cast_nullable_to_non_nullable
                        as List<CrewMember>,
          )
          as $Val,
    );
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlayerDataCopyWith<$Res> get player {
    return $PlayerDataCopyWith<$Res>(_value.player, (value) {
      return _then(_value.copyWith(player: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShipDataCopyWith<$Res> get ship {
    return $ShipDataCopyWith<$Res>(_value.ship, (value) {
      return _then(_value.copyWith(ship: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FinanceDataCopyWith<$Res> get finance {
    return $FinanceDataCopyWith<$Res>(_value.finance, (value) {
      return _then(_value.copyWith(finance: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GameStateImplCopyWith<$Res>
    implements $GameStateCopyWith<$Res> {
  factory _$$GameStateImplCopyWith(
    _$GameStateImpl value,
    $Res Function(_$GameStateImpl) then,
  ) = __$$GameStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    PlayerData player,
    ShipData ship,
    int worldTime,
    Map<String, SystemData> systems,
    Map<String, AllianceData> alliances,
    Difficulty difficulty,
    int gameSeed,
    List<GameMessage> messages,
    FinanceData finance,
    List<CrewMember> crew,
  });

  @override
  $PlayerDataCopyWith<$Res> get player;
  @override
  $ShipDataCopyWith<$Res> get ship;
  @override
  $FinanceDataCopyWith<$Res> get finance;
}

/// @nodoc
class __$$GameStateImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameStateImpl>
    implements _$$GameStateImplCopyWith<$Res> {
  __$$GameStateImplCopyWithImpl(
    _$GameStateImpl _value,
    $Res Function(_$GameStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
    Object? ship = null,
    Object? worldTime = null,
    Object? systems = null,
    Object? alliances = null,
    Object? difficulty = null,
    Object? gameSeed = null,
    Object? messages = null,
    Object? finance = null,
    Object? crew = null,
  }) {
    return _then(
      _$GameStateImpl(
        player:
            null == player
                ? _value.player
                : player // ignore: cast_nullable_to_non_nullable
                    as PlayerData,
        ship:
            null == ship
                ? _value.ship
                : ship // ignore: cast_nullable_to_non_nullable
                    as ShipData,
        worldTime:
            null == worldTime
                ? _value.worldTime
                : worldTime // ignore: cast_nullable_to_non_nullable
                    as int,
        systems:
            null == systems
                ? _value._systems
                : systems // ignore: cast_nullable_to_non_nullable
                    as Map<String, SystemData>,
        alliances:
            null == alliances
                ? _value._alliances
                : alliances // ignore: cast_nullable_to_non_nullable
                    as Map<String, AllianceData>,
        difficulty:
            null == difficulty
                ? _value.difficulty
                : difficulty // ignore: cast_nullable_to_non_nullable
                    as Difficulty,
        gameSeed:
            null == gameSeed
                ? _value.gameSeed
                : gameSeed // ignore: cast_nullable_to_non_nullable
                    as int,
        messages:
            null == messages
                ? _value._messages
                : messages // ignore: cast_nullable_to_non_nullable
                    as List<GameMessage>,
        finance:
            null == finance
                ? _value.finance
                : finance // ignore: cast_nullable_to_non_nullable
                    as FinanceData,
        crew:
            null == crew
                ? _value._crew
                : crew // ignore: cast_nullable_to_non_nullable
                    as List<CrewMember>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GameStateImpl implements _GameState {
  const _$GameStateImpl({
    required this.player,
    required this.ship,
    required this.worldTime,
    required final Map<String, SystemData> systems,
    required final Map<String, AllianceData> alliances,
    required this.difficulty,
    required this.gameSeed,
    required final List<GameMessage> messages,
    required this.finance,
    required final List<CrewMember> crew,
  }) : _systems = systems,
       _alliances = alliances,
       _messages = messages,
       _crew = crew;

  factory _$GameStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameStateImplFromJson(json);

  @override
  final PlayerData player;
  @override
  final ShipData ship;
  @override
  final int worldTime;
  final Map<String, SystemData> _systems;
  @override
  Map<String, SystemData> get systems {
    if (_systems is EqualUnmodifiableMapView) return _systems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_systems);
  }

  final Map<String, AllianceData> _alliances;
  @override
  Map<String, AllianceData> get alliances {
    if (_alliances is EqualUnmodifiableMapView) return _alliances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_alliances);
  }

  @override
  final Difficulty difficulty;
  @override
  final int gameSeed;
  final List<GameMessage> _messages;
  @override
  List<GameMessage> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  final FinanceData finance;
  final List<CrewMember> _crew;
  @override
  List<CrewMember> get crew {
    if (_crew is EqualUnmodifiableListView) return _crew;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_crew);
  }

  @override
  String toString() {
    return 'GameState(player: $player, ship: $ship, worldTime: $worldTime, systems: $systems, alliances: $alliances, difficulty: $difficulty, gameSeed: $gameSeed, messages: $messages, finance: $finance, crew: $crew)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameStateImpl &&
            (identical(other.player, player) || other.player == player) &&
            (identical(other.ship, ship) || other.ship == ship) &&
            (identical(other.worldTime, worldTime) ||
                other.worldTime == worldTime) &&
            const DeepCollectionEquality().equals(other._systems, _systems) &&
            const DeepCollectionEquality().equals(
              other._alliances,
              _alliances,
            ) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            (identical(other.gameSeed, gameSeed) ||
                other.gameSeed == gameSeed) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.finance, finance) || other.finance == finance) &&
            const DeepCollectionEquality().equals(other._crew, _crew));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    player,
    ship,
    worldTime,
    const DeepCollectionEquality().hash(_systems),
    const DeepCollectionEquality().hash(_alliances),
    difficulty,
    gameSeed,
    const DeepCollectionEquality().hash(_messages),
    finance,
    const DeepCollectionEquality().hash(_crew),
  );

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      __$$GameStateImplCopyWithImpl<_$GameStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameStateImplToJson(this);
  }
}

abstract class _GameState implements GameState {
  const factory _GameState({
    required final PlayerData player,
    required final ShipData ship,
    required final int worldTime,
    required final Map<String, SystemData> systems,
    required final Map<String, AllianceData> alliances,
    required final Difficulty difficulty,
    required final int gameSeed,
    required final List<GameMessage> messages,
    required final FinanceData finance,
    required final List<CrewMember> crew,
  }) = _$GameStateImpl;

  factory _GameState.fromJson(Map<String, dynamic> json) =
      _$GameStateImpl.fromJson;

  @override
  PlayerData get player;
  @override
  ShipData get ship;
  @override
  int get worldTime;
  @override
  Map<String, SystemData> get systems;
  @override
  Map<String, AllianceData> get alliances;
  @override
  Difficulty get difficulty;
  @override
  int get gameSeed;
  @override
  List<GameMessage> get messages;
  @override
  FinanceData get finance;
  @override
  List<CrewMember> get crew;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
