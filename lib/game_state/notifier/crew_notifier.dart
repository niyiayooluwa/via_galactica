import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/game_message.dart';
import '../models/crew_member.dart';
import '../models/enums.dart';

/// Handles hiring, dismissing, and training crew and passengers.
mixin CrewNotifier on StateNotifier<GameState?> {

  /// Hires a crew member. Wage is deducted each tick.
  void hireCrew(CrewMember member) {
    if (state == null) return;
    final current = state!;

    state = current.copyWith(
      crew: [...current.crew, member],
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Hired ${member.name} for ${member.wageOrFare} cr/day.',
        ),
      ],
    );
  }

  /// Dismisses a crew member by id.
  void dismissCrew(String memberId) {
    if (state == null) return;
    final current = state!;

    final member = current.crew.firstWhere(
      (m) => m.id == memberId,
      orElse: () => throw Exception('Crew member $memberId not found'),
    );

    state = current.copyWith(
      crew: current.crew.where((m) => m.id != memberId).toList(),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: '${member.name} has left the ship.',
        ),
      ],
    );
  }

  /// Boards a passenger and collects their fare immediately.
  void boardPassenger(CrewMember passenger) {
    if (state == null) return;
    final current = state!;

    state = current.copyWith(
      crew: [...current.crew, passenger],
      player: current.player.copyWith(
        credits: current.player.credits + passenger.wageOrFare,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: '${passenger.name} boarded. Collected ${passenger.wageOrFare} cr fare.',
        ),
      ],
    );
  }

  /// Disembarks a passenger. Gives bonus if delivered on time.
  void disembarkPassenger(String passengerId) {
    if (state == null) return;
    final current = state!;

    final passenger = current.crew.firstWhere(
      (m) => m.id == passengerId,
      orElse: () => throw Exception('Passenger $passengerId not found'),
    );

    final onTime = passenger.deadlineDay == null ||
        current.worldTime <= passenger.deadlineDay!;
    final bonus = onTime ? (passenger.wageOrFare * 0.5).round() : 0;

    state = current.copyWith(
      crew: current.crew.where((m) => m.id != passengerId).toList(),
      player: current.player.copyWith(
        credits: current.player.credits + bonus,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: onTime
              ? '${passenger.name} disembarked on time. Bonus: $bonus cr.'
              : '${passenger.name} disembarked late. No bonus.',
        ),
      ],
    );
  }

  /// Permanently increases [skill] for crew member [memberId].
  /// Cannot train droids or crew with serious police records.
  /// Cost scales with current skill level.
  void trainCrew(String memberId, SkillType skill) {
    if (state == null) return;
    final current = state!;

    final index = current.crew.indexWhere((m) => m.id == memberId);
    if (index == -1) return;

    final member = current.crew[index];
    if (member.isDroid) return;
    if (member.policeRecord == PoliceRecord.serious) return;

    final currentLevel = member.skills[skill] ?? 0;
    if (currentLevel >= 14) return;

    // Cost scales: (currentLevel + 1) × 500
    final cost = (currentLevel + 1) * 500;
    if (current.player.credits < cost) return;

    final updatedSkills = Map<SkillType, int>.from(member.skills);
    updatedSkills[skill] = currentLevel + 1;

    final updatedCrew = List<CrewMember>.from(current.crew);
    updatedCrew[index] = member.copyWith(skills: updatedSkills);

    state = current.copyWith(
      crew: updatedCrew,
      player: current.player.copyWith(
        credits: current.player.credits - cost,
      ),
      messages: [
        ...current.messages,
        GameMessage(
          day: current.worldTime,
          text: 'Trained ${member.name} in ${skill.name} for $cost cr. '
              'New level: ${currentLevel + 1}.',
        ),
      ],
    );
  }
}