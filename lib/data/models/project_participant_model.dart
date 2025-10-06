import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_participant_model.freezed.dart';
part 'project_participant_model.g.dart';

@freezed
abstract class ProjectParticipant with _$ProjectParticipant {
  const factory ProjectParticipant({
    required String projectId,
    required String participantId,
    required String roleOnProject,
    required String skillRole,
    DateTime? createdAt,
  }) = _ProjectParticipant;

  factory ProjectParticipant.fromJson(Map<String, dynamic> json) =>
      _$ProjectParticipantFromJson(json);
}

// date helpers removed (not used)
