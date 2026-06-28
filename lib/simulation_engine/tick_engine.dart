import 'dart:math';
import '../game_state/models/game_state.dart';
import '../game_state/models/system_data.dart';
import '../game_state/models/game_message.dart';

/// Advances the galaxy simulation by one day.
/// Called on wait() and on arrival after travel.
class TickEngine {
  static final Random _random = Random();

  /// Returns an updated [GameState] after one tick.
  static GameState tick(GameState state) {
    final updatedSystems = <String, SystemData>{};
    final newMessages = <GameMessage>[];

    for (final entry in state.systems.entries) {
      final system = entry.value;

      // Nudge supply and demand slightly each tick
      final updatedDemand = _nudgeMap(system.demandMap);
      final updatedSupply = _nudgeMap(system.supplyMap);

      // Small chance of security drift
      var security = system.security;
      if (_random.nextDouble() < 0.05) {
        security = (security + (_random.nextDouble() - 0.5) * 0.05).clamp(
          0.0,
          1.0,
        );
      }

      // Random event — 1% chance per system per tick
      if (_random.nextDouble() < 0.01) {
        final event = _randomEvent(system, state.worldTime);
        if (event != null) {
          newMessages.add(event.message);
          updatedSystems[entry.key] = system.copyWith(
            demandMap: _applyEvent(updatedDemand, event.demandModifiers),
            supplyMap: _applyEvent(updatedSupply, event.supplyModifiers),
            security: security,
          );
          continue;
        }
      }

      updatedSystems[entry.key] = system.copyWith(
        demandMap: updatedDemand,
        supplyMap: updatedSupply,
        security: security,
      );
    }

    return state.copyWith(
      systems: updatedSystems,
      messages: [...state.messages, ...newMessages],
    );
  }

  // ─── Market fluctuation ───────────────────────────────────────────────────

  /// Nudges each value in [map] by a tiny random amount.
  /// Values are clamped to [0.5, 3.0].
  static Map<String, double> _nudgeMap(Map<String, double> map) {
    return {
      for (final entry in map.entries)
        entry.key: (entry.value + (_random.nextDouble() - 0.5) * 0.05).clamp(
          0.5,
          3.0,
        ),
    };
  }

  static Map<String, double> _applyEvent(
    Map<String, double> base,
    Map<String, double> modifiers,
  ) {
    final result = Map<String, double>.from(base);
    for (final entry in modifiers.entries) {
      result[entry.key] = ((result[entry.key] ?? 1.0) * entry.value).clamp(
        0.5,
        3.0,
      );
    }
    return result;
  }

  // ─── Random events ────────────────────────────────────────────────────────

  static _EventData? _randomEvent(SystemData system, int worldTime) {
    final roll = _random.nextInt(6);
    switch (roll) {
      case 0:
        return _EventData(
          message: GameMessage(
            day: worldTime,
            text:
                'PLAGUE OUTBREAK at ${system.name}. '
                'Medicine demand has surged.',
          ),
          demandModifiers: {'medicine': 2.5},
          supplyModifiers: {},
        );
      case 1:
        return _EventData(
          message: GameMessage(
            day: worldTime,
            text:
                'WAR DECLARED near ${system.name}. '
                'Weapons and food demand rising.',
          ),
          demandModifiers: {'weapons': 3.0, 'food': 1.8},
          supplyModifiers: {},
        );
      case 2:
        return _EventData(
          message: GameMessage(
            day: worldTime,
            text:
                'MINING BOOM at ${system.name}. '
                'Ore and metals flooding the market.',
          ),
          demandModifiers: {},
          supplyModifiers: {'ore': 2.0, 'metals': 2.0},
        );
      case 3:
        return _EventData(
          message: GameMessage(
            day: worldTime,
            text:
                'CULTURAL FESTIVAL at ${system.name}. '
                'Luxury goods and art in high demand.',
          ),
          demandModifiers: {'luxury_goods': 2.0, 'art_works': 2.0},
          supplyModifiers: {},
        );
      case 4:
        return _EventData(
          message: GameMessage(
            day: worldTime,
            text:
                'PIRATE SURGE reported near ${system.name}. '
                'Security forces stretched thin.',
          ),
          demandModifiers: {},
          supplyModifiers: {},
        );
      default:
        return null;
    }
  }
}

class _EventData {
  final GameMessage message;
  final Map<String, double> demandModifiers;
  final Map<String, double> supplyModifiers;

  const _EventData({
    required this.message,
    required this.demandModifiers,
    required this.supplyModifiers,
  });
}
