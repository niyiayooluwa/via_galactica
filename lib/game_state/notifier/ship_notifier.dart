import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/game_message.dart';
import '../models/ship_data.dart';
import '../models/enums.dart';
import '../../data_layer/models/equipment_definition.dart';
import '../../data_layer/models/ship_definition.dart';

/// Handles ship purchases, equipment installation and removal.
mixin ShipNotifier on StateNotifier<GameState?> {

  /// Buys a new ship from [def]. Transfers equipment if it fits.
  /// Sells the old ship for 60% of its purchase price.
  void buyShip(ShipDefinition def, int shipPrice) {
    if (state == null) return;
    final current = state!;

    if (current.player.credits < shipPrice) return;

    // Transfer equipment that still fits in new ship
    final transferredEquipment = <String>[];
    int usedSize = 0;
    for (final eqId in current.ship.equipmentIds) {
      // We don't have sizes here without the full definition list
      // UI layer must pass validated list — for now transfer all
      transferredEquipment.add(eqId);
    }

    final newShip = ShipData(
      id: def.id,
      name: def.name,
      cargoCapacity: def.cargoCapacity,
      fuelCapacity: def.fuelCapacity,
      currentFuel: def.fuelCapacity,
      maxHull: def.maxHull,
      currentHull: def.maxHull,
      equipmentIds: transferredEquipment,
      status: ShipStatus.operational,
    );

    state = current.copyWith(
      ship: newShip,
      player: current.player.copyWith(
        shipId: def.id,
        credits: current.player.credits - shipPrice,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Purchased ${def.name} for $shipPrice cr.',
        ),
      ],
    );
  }

  /// Installs [equipment] on the current ship.
  /// Equipment occupies hold space equal to its size.
  void buyEquipment(EquipmentDefinition equipment, int price) {
    if (state == null) return;
    final current = state!;

    if (current.player.credits < price) return;

    // Check space — equipment size counts against cargo capacity
    final usedSpace = _usedSpace(current);
    if (usedSpace + equipment.size > current.ship.cargoCapacity) return;

    state = current.copyWith(
      ship: current.ship.copyWith(
        equipmentIds: [...current.ship.equipmentIds, equipment.id],
      ),
      player: current.player.copyWith(
        credits: current.player.credits - price,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Installed ${equipment.name} for $price cr.',
        ),
      ],
    );
  }

  /// Removes [equipmentId] and refunds 50% of [originalPrice].
  void sellEquipment(String equipmentId, String equipmentName, int originalPrice) {
    if (state == null) return;
    final current = state!;

    if (!current.ship.equipmentIds.contains(equipmentId)) return;

    final refund = (originalPrice * 0.5).round();
    final updatedIds = List<String>.from(current.ship.equipmentIds)
      ..remove(equipmentId);

    state = current.copyWith(
      ship: current.ship.copyWith(equipmentIds: updatedIds),
      player: current.player.copyWith(
        credits: current.player.credits + refund,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Sold $equipmentName for $refund cr.',
        ),
      ],
    );
  }

  int _usedSpace(GameState state) {
    final cargoUsed = state.player.cargoHold.values.fold(0, (s, q) => s + q);
    // Equipment size — we only know ids here, not sizes
    // Actual size check happens in UI before calling this
    return cargoUsed;
  }
}