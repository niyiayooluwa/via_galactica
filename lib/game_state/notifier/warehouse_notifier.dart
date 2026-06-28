import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/game_message.dart';

/// Handles depositing and withdrawing cargo from system warehouses.
mixin WarehouseNotifier on StateNotifier<GameState?> {

  /// Deposits [quantity] of [goodId] into the warehouse at the current system.
  void depositToWarehouse(String goodId, int quantity) {
    if (state == null) return;
    final current = state!;

    final systemId = current.player.currentSystemId;
    final held = current.player.cargoHold[goodId] ?? 0;
    if (held < quantity) return;

    final updatedCargo = Map<String, int>.from(current.player.cargoHold);
    updatedCargo[goodId] = held - quantity;
    if (updatedCargo[goodId] == 0) updatedCargo.remove(goodId);

    final warehouses = Map<String, Map<String, int>>.from(
      current.player.warehouseHolds,
    );
    final thisWarehouse = Map<String, int>.from(warehouses[systemId] ?? {});
    thisWarehouse[goodId] = (thisWarehouse[goodId] ?? 0) + quantity;
    warehouses[systemId] = thisWarehouse;

    state = current.copyWith(
      player: current.player.copyWith(
        cargoHold: updatedCargo,
        warehouseHolds: warehouses,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Deposited $quantity × $goodId into $systemId warehouse.',
        ),
      ],
    );
  }

  /// Withdraws [quantity] of [goodId] from the warehouse at the current system.
  void withdrawFromWarehouse(String goodId, int quantity) {
    if (state == null) return;
    final current = state!;

    final systemId = current.player.currentSystemId;
    final warehouse = current.player.warehouseHolds[systemId] ?? {};
    final stored = warehouse[goodId] ?? 0;
    if (stored < quantity) return;

    final updatedCargo = Map<String, int>.from(current.player.cargoHold);
    updatedCargo[goodId] = (updatedCargo[goodId] ?? 0) + quantity;

    final warehouses = Map<String, Map<String, int>>.from(
      current.player.warehouseHolds,
    );
    final thisWarehouse = Map<String, int>.from(warehouses[systemId] ?? {});
    thisWarehouse[goodId] = stored - quantity;
    if (thisWarehouse[goodId] == 0) thisWarehouse.remove(goodId);
    warehouses[systemId] = thisWarehouse;

    state = current.copyWith(
      player: current.player.copyWith(
        cargoHold: updatedCargo,
        warehouseHolds: warehouses,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Withdrew $quantity × $goodId from $systemId warehouse.',
        ),
      ],
    );
  }
}