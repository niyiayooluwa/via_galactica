import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/game_message.dart';
import '../models/system_data.dart';
import '../models/enums.dart';

/// Handles all travel-related state mutations.
mixin TravelNotifier on StateNotifier<GameState?> {

  /// Travels to [destinationId] if it is a valid neighbour
  /// and the ship has enough fuel.
  void travel(String destinationId) {
    if (state == null) return;
    final current = state!;

    final currentSystem = current.systems[current.player.currentSystemId];
    final destination = current.systems[destinationId];
    if (currentSystem == null || destination == null) return;
    if (!currentSystem.neighbourIds.contains(destinationId)) return;

    final dist = _distance(
      currentSystem.x, currentSystem.y,
      destination.x, destination.y,
    );

    final fuelCost = (dist / 10) / _fuelEfficiency(current);
    if (current.ship.currentFuel < fuelCost) return;

    final days = (dist / 50).ceil();

    final updatedSystems = Map<String, SystemData>.from(current.systems);
    updatedSystems[currentSystem.id] = currentSystem.copyWith(
      lastVisited: current.worldTime,
    );

    state = current.copyWith(
      player: current.player.copyWith(currentSystemId: destinationId),
      ship: current.ship.copyWith(
        currentFuel: current.ship.currentFuel - fuelCost,
      ),
      worldTime: current.worldTime + days,
      systems: updatedSystems,
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime + days,
          text: 'Arrived at ${destination.name}. '
              'Journey took $days day${days > 1 ? 's' : ''}. '
              'Fuel remaining: ${(current.ship.currentFuel - fuelCost).toStringAsFixed(1)}.',
        ),
        ..._storyTriggers(current, current.worldTime + days),
      ],
    );
  }

  /// Advances time by one day without moving.
  void wait() {
    if (state == null) return;
    final current = state!;
    final name = current.systems[current.player.currentSystemId]?.name ?? 'unknown';

    state = current.copyWith(
      worldTime: current.worldTime + 1,
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime + 1,
          text: 'Waited one day at $name.',
        ),
        ..._storyTriggers(current, current.worldTime + 1),
      ],
    );
  }

  /// Refuels the ship at current system. Costs 10 credits per fuel unit.
  void refuel() {
    if (state == null) return;
    final current = state!;

    final needed = current.ship.fuelCapacity - current.ship.currentFuel;
    if (needed <= 0) return;

    final cost = (needed * 10).round();
    if (current.player.credits < cost) return;

    state = current.copyWith(
      ship: current.ship.copyWith(currentFuel: current.ship.fuelCapacity),
      player: current.player.copyWith(credits: current.player.credits - cost),
      messages: [
        ...current.messages,
        GameMessage(day: current.worldTime, text: 'Refuelled for $cost credits.'),
      ],
    );
  }

  /// Repairs the ship at current system.
  /// Costs 50 cr/hull point (80 cr on Hard).
  void repair() {
    if (state == null) return;
    final current = state!;

    final needed = current.ship.maxHull - current.ship.currentHull;
    if (needed <= 0) return;

    final costPerPoint = current.difficulty == Difficulty.hard ? 80 : 50;
    final cost = needed * costPerPoint;
    if (current.player.credits < cost) return;

    state = current.copyWith(
      ship: current.ship.copyWith(currentHull: current.ship.maxHull),
      player: current.player.copyWith(credits: current.player.credits - cost),
      messages: [
        ...current.messages,
        GameMessage(day: current.worldTime, text: 'Repaired ship for $cost credits.'),
      ],
    );
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────

  double _distance(double x1, double y1, double x2, double y2) {
    final dx = x1 - x2;
    final dy = y1 - y2;
    return sqrt(dx * dx + dy * dy);
  }

  double _fuelEfficiency(GameState state) =>
      state.ship.equipmentIds.contains('ion_drive_advanced') ? 1.4 : 1.0;

  /// Returns story messages if [newDay] crosses a narrative threshold
  /// for the first time. Checks existing messages to avoid duplicates.
  List<GameMessage> _storyTriggers(GameState state, int newDay) {
    final triggers = <GameMessage>[];
    final existing = state.messages.map((m) => m.text).toSet();

    const day30 = 'GALACTIC BULLETIN: Historians mark today as the 300th anniversary '
        'of The Fracture. The collapse of the Grand Compact remains the defining '
        'tragedy of our age.';
    const day60 = 'A grizzled passenger whispers of the Ghost Fleet — warships from '
        'the Fracture war, still drifting in deep space. "Salvagers who find them '
        'never come back poor," he says. "If they come back at all."';
    const day100 = 'SYNDICATE COMMUNIQUÉ: We have noted your trading activity with '
        'interest. Continued distribution of research data to Federation systems '
        'is... inadvisable. Consider this a courtesy warning.';
    const day150 = 'URGENT MISSION: A historian at Novocastria claims to have located '
        'the Lost Compact Charter — the founding document of the Grand Compact. '
        'She needs a trusted courier to deliver it to Sol before the Syndicate '
        'finds out. Reward: 500,000 credits.';

    if (newDay >= 30 && state.worldTime < 30 && !existing.contains(day30)) {
      triggers.add(GameMessage(day: 30, text: day30));
    }
    if (newDay >= 60 && state.worldTime < 60 && !existing.contains(day60)) {
      triggers.add(GameMessage(day: 60, text: day60));
    }
    if (newDay >= 100 && state.worldTime < 100 && !existing.contains(day100)) {
      triggers.add(GameMessage(day: 100, text: day100));
    }
    if (newDay >= 150 && state.worldTime < 150 && !existing.contains(day150)) {
      triggers.add(GameMessage(day: 150, text: day150));
    }

    return triggers;
  }
}