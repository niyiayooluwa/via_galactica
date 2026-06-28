import 'dart:math';
import '../game_state/models/game_state.dart';
import '../game_state/models/enums.dart';

/// Result of a single encounter during travel.
class EncounterResult {
  final String title;
  final String description;
  final int creditsDelta;
  final int hullDelta;
  final Map<String, int> cargoDelta;
  final String? newSystemId;
  final PoliceRecord? newPoliceRecord;

  const EncounterResult({
    required this.title,
    required this.description,
    this.creditsDelta = 0,
    this.hullDelta = 0,
    this.cargoDelta = const {},
    this.newSystemId,
    this.newPoliceRecord,
  });
}

/// Rolls for and resolves random encounters during travel.
class EncounterEngine {
  static final Random _random = Random();

  /// Returns an [EncounterResult] if an encounter occurs, or null otherwise.
  /// Probability scales with low security and high difficulty.
  static EncounterResult? roll({
    required GameState state,
    required String destinationId,
  }) {
    final system = state.systems[state.player.currentSystemId];
    if (system == null) return null;

    // Base probability formula
    final securityModifier = 1.0 - system.security;
    final difficultyModifier =
        state.difficulty == Difficulty.easy
            ? 0.7
            : state.difficulty == Difficulty.moderate
            ? 1.0
            : 1.4;
    final probability = 0.3 * securityModifier * difficultyModifier;

    if (_random.nextDouble() > probability) return null;

    // Pick encounter type
    final roll = _random.nextDouble();
    if (roll < 0.35) return _pirateAttack(state);
    if (roll < 0.55) return _merchantEncounter(state);
    if (roll < 0.70) return _policeInspection(state);
    if (roll < 0.82) return _electricStorm(state);
    if (roll < 0.90) return _cosmicDiscontinuity(state, destinationId);
    return _derelictShip();
  }

  // ─── Encounter types ──────────────────────────────────────────────────────

  static EncounterResult _pirateAttack(GameState state) {
    final warriorSkill = state.player.skills[SkillType.warrior] ?? 5;
    final hasWeapon = state.ship.equipmentIds.any(
      (e) => e.contains('laser') || e.contains('missile'),
    );

    // Player wins if warrior skill is decent or has a weapon
    final playerStrength = warriorSkill + (hasWeapon ? 5 : 0);
    final pirateStrength = 5 + _random.nextInt(8);

    if (playerStrength > pirateStrength) {
      // Player wins — pirates flee, player takes minor damage
      return EncounterResult(
        title: 'Pirate Attack — Repelled',
        description:
            'A pirate vessel attacked but you drove them off. '
            'Minor hull damage sustained.',
        hullDelta: -(_random.nextInt(5) + 1),
      );
    } else {
      // Pirates win — steal credits
      final stolen = (state.player.credits * 0.1).round();
      return EncounterResult(
        title: 'Pirate Attack — Boarded',
        description:
            'Pirates boarded your ship and stole $stolen cr. '
            'Hull damage sustained.',
        creditsDelta: -stolen,
        hullDelta: -(_random.nextInt(10) + 5),
      );
    }
  }

  static EncounterResult _merchantEncounter(GameState state) {
    return const EncounterResult(
      title: 'Merchant Vessel',
      description:
          'A merchant vessel hailed you. '
          'They offered goods at market rates. '
          'You declined and continued on your way.',
    );
  }

  static EncounterResult _policeInspection(GameState state) {
    // Check for illegal cargo
    final hasIllegal = state.player.cargoHold.isNotEmpty;
    if (!hasIllegal) {
      return const EncounterResult(
        title: 'Police Inspection — Cleared',
        description:
            'A police patrol inspected your cargo. '
            'Everything checked out. Safe travels.',
      );
    }
    return EncounterResult(
      title: 'Police Inspection — Warning',
      description:
          'A police patrol boarded and inspected your cargo. '
          'They issued a warning and logged your details.',
      newPoliceRecord: PoliceRecord.minor,
    );
  }

  static EncounterResult _electricStorm(GameState state) {
    final hasStormShield = state.ship.equipmentIds.contains('shield_storm');
    final damage =
        hasStormShield ? _random.nextInt(3) + 1 : _random.nextInt(15) + 5;
    return EncounterResult(
      title: 'Electric Storm',
      description:
          hasStormShield
              ? 'An electric storm buffeted your ship. '
                  'Your storm shield absorbed most of the damage.'
              : 'An electric storm struck your ship, causing serious hull damage. '
                  'Consider installing a storm shield.',
      hullDelta: -damage,
    );
  }

  static EncounterResult _cosmicDiscontinuity(
    GameState state,
    String destinationId,
  ) {
    // Teleport to a random system
    final systemIds = state.systems.keys.toList();
    systemIds.remove(state.player.currentSystemId);
    if (systemIds.isEmpty) {
      return const EncounterResult(
        title: 'Cosmic Discontinuity',
        description: 'A space-time ripple disturbed your journey briefly.',
      );
    }
    final newSystem = systemIds[_random.nextInt(systemIds.length)];
    final name = state.systems[newSystem]?.name ?? newSystem;
    return EncounterResult(
      title: 'Cosmic Discontinuity',
      description:
          'A space-time ripple threw your ship across the galaxy. '
          'You find yourself near $name.',
      newSystemId: newSystem,
    );
  }

  static EncounterResult _derelictShip() {
    final credits = 500 + _random.nextInt(4500);
    return EncounterResult(
      title: 'Derelict Ship',
      description:
          'You found an abandoned vessel drifting in space. '
          'Salvage operation yielded $credits cr.',
      creditsDelta: credits,
    );
  }
}
