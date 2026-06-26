import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models/game_state.dart';
import 'models/game_message.dart';
import 'models/system_data.dart';
import 'models/enums.dart';
import 'save_manager.dart';

// ─── Root provider ────────────────────────────────────────────────────────

final gameProvider = StateNotifierProvider<GameNotifier, GameState?>(
  (ref) => GameNotifier(),
);

// ─── Notifier ─────────────────────────────────────────────────────────────

class GameNotifier extends StateNotifier<GameState?> {
  GameNotifier() : super(null);

  // ─── New game ────────────────────────────────────────────────────────────

  Future<void> newGame(Difficulty difficulty) async {
    state = await SaveManager.newGame(difficulty);
  }

  // ─── Load game ───────────────────────────────────────────────────────────

  Future<void> loadGame() async {
    state = await SaveManager.loadGame();
  }

  // ─── Save ────────────────────────────────────────────────────────────────

  Future<void> save() async {
    if (state == null) return;
    await SaveManager.saveGame(state!);
  }

  // ─── Travel ──────────────────────────────────────────────────────────────

  void travel(String destinationId) {
    if (state == null) return;
    final current = state!;

    final currentSystem = current.systems[current.player.currentSystemId];
    final destination = current.systems[destinationId];
    if (currentSystem == null || destination == null) return;
    if (!currentSystem.neighbourIds.contains(destinationId)) return;

    final dist = _distance(
      currentSystem.x,
      currentSystem.y,
      destination.x,
      destination.y,
    );

    final fuelEfficiency = _getFuelEfficiency(current);
    final fuelCost = (dist / 10) / fuelEfficiency;
    if (current.ship.currentFuel < fuelCost) return;

    final daysTaken = (dist / 50).ceil();

    final updatedSystems = Map<String, SystemData>.from(current.systems);
    updatedSystems[current.player.currentSystemId] = currentSystem.copyWith(
      lastVisited: current.worldTime,
    );

    state = current.copyWith(
      player: current.player.copyWith(currentSystemId: destinationId),
      ship: current.ship.copyWith(
        currentFuel: current.ship.currentFuel - fuelCost,
      ),
      worldTime: current.worldTime + daysTaken,
      systems: updatedSystems,
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime + daysTaken,
          text:
              'Arrived at ${destination.name}. '
              'Journey took $daysTaken day${daysTaken > 1 ? 's' : ''}. '
              'Fuel remaining: ${(current.ship.currentFuel - fuelCost).toStringAsFixed(1)}.',
        ),
      ],
    );
  }

  // ─── Buy good ────────────────────────────────────────────────────────────

  void buyGood(String goodId, int quantity) {
    if (state == null) return;
    final current = state!;

    final system = current.systems[current.player.currentSystemId];
    if (system == null) return;

    final price = getPurchasePrice(
      system: system,
      goodId: goodId,
      negotiatorSkill: _effectiveSkill(current, SkillType.negotiator),
    );

    final totalCost = (price * quantity).round();
    if (current.player.credits < totalCost) return;

    final usedSpace = _usedCargoSpace(current);
    final effectiveCapacity = _effectiveCargoCapacity(current);
    if (usedSpace + quantity > effectiveCapacity) return;

    final updatedCargo = Map<String, int>.from(current.player.cargoHold);
    updatedCargo[goodId] = (updatedCargo[goodId] ?? 0) + quantity;

    state = current.copyWith(
      player: current.player.copyWith(
        credits: current.player.credits - totalCost,
        cargoHold: updatedCargo,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Bought $quantity units of $goodId for $totalCost credits.',
        ),
      ],
    );
  }

  // ─── Sell good ───────────────────────────────────────────────────────────

  void sellGood(String goodId, int quantity) {
    if (state == null) return;
    final current = state!;

    final system = current.systems[current.player.currentSystemId];
    if (system == null) return;

    final held = current.player.cargoHold[goodId] ?? 0;
    if (held < quantity) return;

    final price = getSalePrice(
      system: system,
      goodId: goodId,
      negotiatorSkill: _effectiveSkill(current, SkillType.negotiator),
    );

    final totalEarned = (price * quantity).round();

    final updatedCargo = Map<String, int>.from(current.player.cargoHold);
    updatedCargo[goodId] = held - quantity;
    if (updatedCargo[goodId] == 0) updatedCargo.remove(goodId);

    state = current.copyWith(
      player: current.player.copyWith(
        credits: current.player.credits + totalEarned,
        cargoHold: updatedCargo,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Sold $quantity units of $goodId for $totalEarned credits.',
        ),
      ],
    );
  }

  // ─── Wait ────────────────────────────────────────────────────────────────

  void wait() {
    if (state == null) return;
    final current = state!;
    final systemName =
        current.systems[current.player.currentSystemId]?.name ?? 'unknown';

    state = current.copyWith(
      worldTime: current.worldTime + 1,
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime + 1,
          text: 'Waited one day at $systemName.',
        ),
      ],
    );
  }

  // ─── Refuel ──────────────────────────────────────────────────────────────

  void refuel() {
    if (state == null) return;
    final current = state!;

    final fuelNeeded = current.ship.fuelCapacity - current.ship.currentFuel;
    if (fuelNeeded <= 0) return;

    final cost = (fuelNeeded * 10).round();
    if (current.player.credits < cost) return;

    state = current.copyWith(
      ship: current.ship.copyWith(currentFuel: current.ship.fuelCapacity),
      player: current.player.copyWith(credits: current.player.credits - cost),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Refuelled for $cost credits.',
        ),
      ],
    );
  }

  // ─── Repair ──────────────────────────────────────────────────────────────

  void repair() {
    if (state == null) return;
    final current = state!;

    final hullNeeded = current.ship.maxHull - current.ship.currentHull;
    if (hullNeeded <= 0) return;

    final costPerPoint = current.difficulty == Difficulty.hard ? 80 : 50;
    final cost = hullNeeded * costPerPoint;
    if (current.player.credits < cost) return;

    state = current.copyWith(
      ship: current.ship.copyWith(currentHull: current.ship.maxHull),
      player: current.player.copyWith(credits: current.player.credits - cost),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Repaired ship for $cost credits.',
        ),
      ],
    );
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────

  double _distance(double x1, double y1, double x2, double y2) {
    final dx = x1 - x2;
    final dy = y1 - y2;
    return sqrt(dx * dx + dy * dy);
  }

  double _getFuelEfficiency(GameState state) {
    return state.ship.equipmentIds.contains('ion_drive_advanced') ? 1.4 : 1.0;
  }

  int _effectiveSkill(GameState state, SkillType type) {
    final base = state.player.skills[type] ?? 5;
    int bonus = 0;
    if (type == SkillType.negotiator &&
        state.ship.equipmentIds.contains('trade_assistant')) {
      bonus += 2;
    }
    if (type == SkillType.pilot &&
        state.ship.equipmentIds.contains('nav_computer')) {
      bonus += 2;
    }
    if (type == SkillType.warrior &&
        state.ship.equipmentIds.contains('weapons_targeting')) {
      bonus += 2;
    }
    if (type == SkillType.technician &&
        state.ship.equipmentIds.contains('repair_droid')) {
      bonus += 2;
    }
    return (base + bonus).clamp(0, 14);
  }

  int _usedCargoSpace(GameState state) {
    return state.player.cargoHold.values.fold(0, (sum, qty) => sum + qty);
  }

  int _effectiveCargoCapacity(GameState state) {
    int capacity = state.ship.cargoCapacity;
    if (state.ship.equipmentIds.contains('cargo_expansion_small')) {
      capacity += 10;
    }
    if (state.ship.equipmentIds.contains('cargo_expansion_large')) {
      capacity += 30;
    }
    return capacity;
  }
}

// ─── Pricing (pure functions, used directly by UI) ────────────────────────

double getPurchasePrice({
  required SystemData system,
  required String goodId,
  required int negotiatorSkill,
}) {
  final demand = system.demandMap[goodId] ?? 1.0;
  final supply = system.supplyMap[goodId] ?? 1.0;
  final negotiatorBonus = 1.0 - (negotiatorSkill * 0.01);
  return 100 * (demand / supply) * negotiatorBonus;
}

double getSalePrice({
  required SystemData system,
  required String goodId,
  required int negotiatorSkill,
}) {
  final demand = system.demandMap[goodId] ?? 1.0;
  final supply = system.supplyMap[goodId] ?? 1.0;
  final negotiatorBonus = 0.85 + (negotiatorSkill * 0.01);
  return 100 * (demand / supply) * negotiatorBonus;
}

// ─── Convenience providers ────────────────────────────────────────────────

final currentGameProvider = Provider<GameState?>((ref) {
  return ref.watch(gameProvider);
});

final hasActiveGameProvider = Provider<bool>((ref) {
  return ref.watch(currentGameProvider) != null;
});
