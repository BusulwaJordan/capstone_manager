// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Participant _$ParticipantFromJson(Map<String, dynamic> json) => _Participant(
  participantId: json['participantId'] as String,
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  affiliation: json['affiliation'] as String,
  specialization: json['specialization'] as String,
  crossSkillTrained: json['crossSkillTrained'] as bool,
  institution: json['institution'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ParticipantToJson(_Participant instance) =>
    <String, dynamic>{
      'participantId': instance.participantId,
      'fullName': instance.fullName,
      'email': instance.email,
      'affiliation': instance.affiliation,
      'specialization': instance.specialization,
      'crossSkillTrained': instance.crossSkillTrained,
      'institution': instance.institution,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
