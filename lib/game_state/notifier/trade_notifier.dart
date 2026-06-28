import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/game_message.dart';
import '../models/enums.dart';
import '../../data_layer/models/good_definition.dart';
import '../../simulation_engine/economy.dart';

/// Handles all cargo buying and selling.
mixin TradeNotifier on StateNotifier<GameState?> {
  /// Buys [quantity] units of [good] at the current system.
  void buyGood(GoodDefinition good, int quantity) {
    if (state == null) return;
    final current = state!;

    final system = current.systems[current.player.currentSystemId];
    if (system == null) return;

    if (!Economy.canBuy(system: system, good: good)) return;

    final price = Economy.getPurchasePrice(
      system: system,
      good: good,
      negotiatorSkill: effectiveSkill(current, SkillType.negotiator),
    );

    final totalCost = price * quantity;
    if (current.player.credits < totalCost) return;

    final usedSpace = _usedCargoSpace(current);
    if (usedSpace + quantity > _effectiveCargoCapacity(current)) return;

    final updatedCargo = Map<String, int>.from(current.player.cargoHold);
    updatedCargo[good.id] = (updatedCargo[good.id] ?? 0) + quantity;

    state = current.copyWith(
      player: current.player.copyWith(
        credits: current.player.credits - totalCost,
        cargoHold: updatedCargo,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Bought $quantity × ${good.name} for $totalCost cr.',
        ),
      ],
    );
  }

  /// Sells [quantity] units of [good] at the current system.
  void sellGood(GoodDefinition good, int quantity) {
    if (state == null) return;
    final current = state!;

    final system = current.systems[current.player.currentSystemId];
    if (system == null) return;

    final held = current.player.cargoHold[good.id] ?? 0;
    if (held < quantity) return;

    if (!Economy.canSell(
      system: system,
      good: good,
      policeRecords: current.player.policeRecords,
    )) {
      return;
    }

    final price = Economy.getSalePrice(
      system: system,
      good: good,
      negotiatorSkill: effectiveSkill(current, SkillType.negotiator),
    );

    final totalEarned = price * quantity;

    final updatedCargo = Map<String, int>.from(current.player.cargoHold);
    updatedCargo[good.id] = held - quantity;
    if (updatedCargo[good.id] == 0) updatedCargo.remove(good.id);

    state = current.copyWith(
      player: current.player.copyWith(
        credits: current.player.credits + totalEarned,
        cargoHold: updatedCargo,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Sold $quantity × ${good.name} for $totalEarned cr.',
        ),
      ],
    );
  }

  // ─── Shared helpers (also used by TravelNotifier) ─────────────────────────

  /// Returns effective skill level for [type], capped at 14.
  /// Takes the max of player skill and highest crew skill of that type,
  /// then adds equipment bonuses.
  int effectiveSkill(GameState state, SkillType type) {
    int base = state.player.skills[type] ?? 5;

    // Crew synergy — take highest skill among all crew
    for (final member in state.crew) {
      final crewSkill = member.skills[type] ?? 0;
      if (crewSkill > base) base = crewSkill;
    }

    // Equipment bonuses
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

  int _usedCargoSpace(GameState state) =>
      state.player.cargoHold.values.fold(0, (s, q) => s + q);

  int _effectiveCargoCapacity(GameState state) {
    int cap = state.ship.cargoCapacity;
    if (state.ship.equipmentIds.contains('cargo_expansion_small')) cap += 10;
    if (state.ship.equipmentIds.contains('cargo_expansion_large')) cap += 30;
    return cap;
  }
}
