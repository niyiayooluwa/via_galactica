import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:via_galactica/game_state/models/enums.dart';
import 'package:via_galactica/game_state/models/game_state.dart';
import 'package:via_galactica/game_state/notifier/crew_notifier.dart';
import 'package:via_galactica/game_state/notifier/finance_notifier.dart';
import 'package:via_galactica/game_state/notifier/ship_notifier.dart';
import 'package:via_galactica/game_state/notifier/trade_notifier.dart';
import 'package:via_galactica/game_state/notifier/travel_notifier.dart';
import 'package:via_galactica/game_state/notifier/warehouse_notifier.dart';
import 'package:via_galactica/game_state/save_manager.dart';

/// Root game state notifier. Composed from focused mixins.
class GameNotifier extends StateNotifier<GameState?>
    with
        TravelNotifier,
        TradeNotifier,
        ShipNotifier,
        FinanceNotifier,
        CrewNotifier,
        WarehouseNotifier {
  GameNotifier() : super(null);

  /// Starts a new game with the given [difficulty].
  Future<void> newGame(Difficulty difficulty) async {
    state = await SaveManager.newGame(difficulty);
  }

  /// Loads the most recent save file.
  Future<void> loadGame() async {
    state = await SaveManager.loadGame();
  }

  /// Saves the current game state to disk.
  Future<void> save() async {
    if (state == null) return;
    await SaveManager.saveGame(state!);
  }
}

// ─── Providers ────────────────────────────────────────────────────────────────

final gameProvider = StateNotifierProvider<GameNotifier, GameState?>(
  (ref) => GameNotifier(),
);

final currentGameProvider = Provider<GameState?>(
  (ref) => ref.watch(gameProvider),
);

final hasActiveGameProvider = Provider<bool>(
  (ref) => ref.watch(currentGameProvider) != null,
);

/// Current player score.
/// Formula: (netWorthChange / daysElapsed) × difficultyMultiplier
final scoreProvider = Provider<int>((ref) {
  final state = ref.watch(currentGameProvider);
  if (state == null || state.worldTime == 0) return 0;
  final netWorthChange = state.player.credits - state.player.startingCredits;
  final multiplier = state.difficulty == Difficulty.easy
      ? 1
      : state.difficulty == Difficulty.moderate
          ? 2
          : 3;
  return ((netWorthChange / state.worldTime) * multiplier).round();
});