// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_participant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectParticipant _$ProjectParticipantFromJson(Map<String, dynamic> json) =>
    _ProjectParticipant(
      projectId: json['projectId'] as String,
      participantId: json['participantId'] as String,
      roleOnProject: json['roleOnProject'] as String,
      skillRole: json['skillRole'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$ProjectParticipantToJson(_ProjectParticipant instance) =>
    <String, dynamic>{
      'projectId': instance.projectId,
      'participantId': instance.participantId,
      'roleOnProject': instance.roleOnProject,
      'skillRole': instance.skillRole,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
