import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:via_galactica/game_state/models/finance_data.dart';
import 'models/game_state.dart';
import 'models/player_data.dart';
import 'models/ship_data.dart';
import 'models/enums.dart';
import '../simulation_engine/galaxy_generator.dart';

/// Handles all save/load operations for Via Galactica.
/// Save files are plain JSON — intentionally cheat-friendly.
class SaveManager {
  static const String _fileName = 'via_galactica_save.json';

  static Future<File> _saveFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  /// Serialises [state] to JSON and writes it to disk.
  static Future<void> saveGame(GameState state) async {
    final file = await _saveFile();
    await file.writeAsString(jsonEncode(state.toJson()));
  }

  /// Reads the save file and deserialises it.
  /// Returns null if no save exists or the file is corrupted.
  static Future<GameState?> loadGame() async {
    try {
      final file = await _saveFile();
      if (!await file.exists()) return null;
      final map = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      return GameState.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  /// Deletes the save file.
  static Future<void> deleteSave() async {
    final file = await _saveFile();
    if (await file.exists()) await file.delete();
  }

  /// Returns true if a save file exists on disk.
  static Future<bool> saveExists() async {
    return (await _saveFile()).exists();
  }

  /// Generates a fresh [GameState] for a new game and saves it.
  static Future<GameState> newGame(Difficulty difficulty) async {
    final seed = DateTime.now().millisecondsSinceEpoch;
    final result = GalaxyGenerator.generate(seed, difficulty);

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
      crew: [],
      finance: FinanceData(
        bankBalances: {},
        activeLoans: {},
        insuranceAmount: null,
        insurerSystemId: null,
        premiumPerDay: 0,
        lotteryTickets: {},
      ),
    );

    await saveGame(state);
    return state;
  }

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
