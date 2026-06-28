import 'dart:math';
import '../game_state/models/system_data.dart';
import '../game_state/models/enums.dart';
import '../data_layer/models/good_definition.dart';

/// Pure pricing functions. No state. No side effects.
/// All price calculations in the game go through here.
class Economy {
  static final Random _random = Random();

  /// What the player pays when buying [good] at [system].
  /// Negotiator skill reduces purchase price by 1% per point.
  static int getPurchasePrice({
    required SystemData system,
    required GoodDefinition good,
    required int negotiatorSkill,
  }) {
    final price = _basePrice(system, good);
    final negotiatorMultiplier = 1.0 - (negotiatorSkill * 0.01);
    return (price * negotiatorMultiplier).round();
  }

  /// What the player receives when selling [good] at [system].
  /// Always lower than purchase price.
  /// Negotiator skill improves sale return — base 85%, max skill = 99%.
  static int getSalePrice({
    required SystemData system,
    required GoodDefinition good,
    required int negotiatorSkill,
  }) {
    final price = _basePrice(system, good);
    final negotiatorMultiplier = 0.85 + (negotiatorSkill * 0.01);
    return (price * negotiatorMultiplier).round();
  }

  /// Returns true if [good] can be purchased at [system].
  /// Illegal goods are not available on the open market.
  /// Uninhabited systems sell nothing.
  static bool canBuy({
    required SystemData system,
    required GoodDefinition good,
  }) {
    if (system.status == SystemStatus.uninhabited) return false;
    return _legalStatus(system, good) != GoodLegalStatus.illegal;
  }

  /// Returns true if [good] can be sold at [system].
  /// Restricted goods require a clean police record to sell.
  static bool canSell({
    required SystemData system,
    required GoodDefinition good,
    required Map<String, PoliceRecord> policeRecords,
  }) {
    if (system.status == SystemStatus.uninhabited) return false;
    final status = _legalStatus(system, good);
    if (status == GoodLegalStatus.illegal) return false;
    if (status == GoodLegalStatus.restricted) {
      final record = policeRecords[system.id] ?? PoliceRecord.clean;
      return record == PoliceRecord.clean;
    }
    return true;
  }

  /// Profit margin percentage if buying at [currentSystem] and selling
  /// at [selectedSystem]. Positive = profitable.
  static double priceDiffPercent({
    required SystemData currentSystem,
    required SystemData selectedSystem,
    required GoodDefinition good,
    required int negotiatorSkill,
  }) {
    final buyPrice = getPurchasePrice(
      system: currentSystem,
      good: good,
      negotiatorSkill: negotiatorSkill,
    );
    final sellPrice = getSalePrice(
      system: selectedSystem,
      good: good,
      negotiatorSkill: negotiatorSkill,
    );
    if (buyPrice == 0) return 0;
    return ((sellPrice - buyPrice) / buyPrice) * 100;
  }

  /// Returns true if the player is carrying any cargo that is
  /// illegal at [system].
  static bool isCarryingIllegalCargo({
    required SystemData system,
    required Map<String, int> cargoHold,
    required List<GoodDefinition> allGoods,
  }) {
    for (final goodId in cargoHold.keys) {
      if ((cargoHold[goodId] ?? 0) == 0) continue;
      final good = allGoods.firstWhere(
        (g) => g.id == goodId,
        orElse: () => throw Exception('Unknown good: $goodId'),
      );
      if (_legalStatus(system, good) == GoodLegalStatus.illegal) return true;
    }
    return false;
  }

  // ─── Internal ─────────────────────────────────────────────────────────────

  /// Full price formula:
  /// basePrice × (demand/supply) × wealthModifier × legalModifier × noise
  static double _basePrice(SystemData system, GoodDefinition good) {
    final demand = system.demandMap[good.id] ?? 1.0;
    final supply = system.supplyMap[good.id] ?? 1.0;

    double price = good.basePrice * (demand / supply);

    // Richer systems charge more and pay more
    price *= 1.0 + (system.wealth - 0.5) * 0.3;

    // Legal status premium
    final status = _legalStatus(system, good);
    if (status == GoodLegalStatus.illegal) {
      price *= 1.8;
    } else if (status == GoodLegalStatus.restricted) {
      price *= 1.3;
    }

    // Small random noise based on volatility
    final noise = 1.0 + (_random.nextDouble() - 0.5) * good.volatility * 0.2;
    price *= noise;

    return price.clamp(1.0, double.infinity);
  }

  static GoodLegalStatus _legalStatus(SystemData system, GoodDefinition good) {
    final key = system.government.name;
    switch (good.legalStatus[key]) {
      case 'illegal':
        return GoodLegalStatus.illegal;
      case 'restricted':
        return GoodLegalStatus.restricted;
      default:
        return GoodLegalStatus.legal;
    }
  }
}
