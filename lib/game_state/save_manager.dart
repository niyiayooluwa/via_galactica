import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'models/game_state.dart';
import 'models/player_data.dart';
import 'models/ship_data.dart';
import 'models/enums.dart';
import '../simulation_engine/galaxy_generator.dart';

class SaveManager {
  static const String _fileName = 'via_galactica_save.json';

  // ─── File path ───────────────────────────────────────────────────────────

  static Future<File> _saveFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  // ─── Save ─────────────────────────────────────────────────────────────────

  static Future<void> saveGame(GameState state) async {
    final file = await _saveFile();
    final json = jsonEncode(state.toJson());
    await file.writeAsString(json);
  }

  // ─── Load ─────────────────────────────────────────────────────────────────

  static Future<GameState?> loadGame() async {
    try {
      final file = await _saveFile();
      if (!await file.exists()) return null;
      final json = await file.readAsString();
      final map = jsonDecode(json) as Map<String, dynamic>;
      return GameState.fromJson(map);
    } catch (e) {
      // Corrupted or missing save — return null, caller handles it
      return null;
    }
  }

  // ─── Delete ───────────────────────────────────────────────────────────────

  static Future<void> deleteSave() async {
    final file = await _saveFile();
    if (await file.exists()) await file.delete();
  }

  static Future<bool> saveExists() async {
    final file = await _saveFile();
    return file.exists();
  }

  // ─── New Game ─────────────────────────────────────────────────────────────

  static Future<GameState> newGame(Difficulty difficulty) async {
    final seed = DateTime.now().millisecondsSinceEpoch;

    final result = GalaxyGenerator.generate(seed, difficulty);

    //final startingSystem = result.systems[result.startingSystemId]!;

    final player = PlayerData(
      credits: _startingCredits(difficulty),
      startingCredits: _startingCredits(difficulty),
      shipId: 'trader_mk1',
      currentSystemId: result.startingSystemId,
      cargoHold: {},
      skills: {
        SkillType.negotiator: 5,
        SkillType.pilot: 5,
        SkillType.warrior: 5,
        SkillType.technician: 5,
      },
      policeRecords: {},
      warehouseHolds: {},
    );

    final ship = ShipData(
      id: 'trader_mk1',
      name: 'Trader Mk1',
      cargoCapacity: 80,
      fuelCapacity: 60.0,
      currentFuel: 60.0,
      maxHull: 80,
      currentHull: 80,
      equipmentIds: ['ion_drive', 'fuel_tank_small'],
      status: ShipStatus.operational,
    );

    final state = GameState(
      player: player,
      ship: ship,
      worldTime: 0,
      systems: result.systems,
      alliances: result.alliances,
      difficulty: difficulty,
      gameSeed: seed,
      messages: [],
    );

    await saveGame(state);
    return state;
  }

  // ─── Starting credits per difficulty ──────────────────────────────────────

  static int _startingCredits(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return 20000;
      case Difficulty.moderate:
        return 12000;
      case Difficulty.hard:
        return 6000;
    }
  }
}
