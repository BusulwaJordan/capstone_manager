// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outcome_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Outcome _$OutcomeFromJson(Map<String, dynamic> json) => _Outcome(
  outcomeId: json['outcomeId'] as String,
  projectId: json['projectId'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  artifactLink: json['artifactLink'] as String?,
  outcomeType: json['outcomeType'] as String,
  qualityCertification: json['qualityCertification'] as String?,
  commercializationStatus: json['commercializationStatus'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$OutcomeToJson(_Outcome instance) => <String, dynamic>{
  'outcomeId': instance.outcomeId,
  'projectId': instance.projectId,
  'title': instance.title,
  'description': instance.description,
  'artifactLink': instance.artifactLink,
  'outcomeType': instance.outcomeType,
  'qualityCertification': instance.qualityCertification,
  'commercializationStatus': instance.commercializationStatus,
  'createdAt': instance.createdAt?.toIso8601String(),
};
