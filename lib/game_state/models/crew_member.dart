import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'crew_member.freezed.dart';
part 'crew_member.g.dart';

/// Role of a crew member.
enum CrewRole { crew, passenger }

/// Defines a crew member or passenger.
@freezed
class CrewMember with _$CrewMember {
  /// Constructor.
  const factory CrewMember({
    required String id,
    required String name,
    required CrewRole role,
    required Map<SkillType, int> skills,
    required int wageOrFare,
    String? destinationId,
    int? deadlineDay,
    String? allianceId,
    required bool isDroid,
    required PoliceRecord policeRecord,
  }) = _CrewMember;

  /// Json deserialization.
  factory CrewMember.fromJson(Map<String, dynamic> json) =>
      _$CrewMemberFromJson(json);
}
