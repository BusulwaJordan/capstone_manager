import 'package:freezed_annotation/freezed_annotation.dart';

part 'participant_model.freezed.dart';
part 'participant_model.g.dart';

@freezed
abstract class Participant with _$Participant {
  const factory Participant({
    required String participantId,
    required String fullName,
    required String email,
    required String affiliation,
    required String specialization,
    required bool crossSkillTrained,
    required String institution,
    DateTime? createdAt,
  }) = _Participant;

  factory Participant.fromJson(Map<String, dynamic> json) =>
      _$ParticipantFromJson(json);
}

// date helpers removed (not used)
