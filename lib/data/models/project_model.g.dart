// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Project _$ProjectFromJson(Map<String, dynamic> json) => _Project(
  projectId: json['projectId'] as String,
  programId: json['programId'] as String,
  facilityId: json['facilityId'] as String,
  title: json['title'] as String,
  natureOfProject: json['natureOfProject'] as String,
  description: json['description'] as String,
  innovationFocus: json['innovationFocus'] as String,
  prototypeStage: json['prototypeStage'] as String,
  testingRequirements: json['testingRequirements'] as String,
  commercializationPlan: json['commercializationPlan'] as String,
  startDate: json['startDate'] == null
      ? null
      : DateTime.parse(json['startDate'] as String),
  endDate: json['endDate'] == null
      ? null
      : DateTime.parse(json['endDate'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ProjectToJson(_Project instance) => <String, dynamic>{
  'projectId': instance.projectId,
  'programId': instance.programId,
  'facilityId': instance.facilityId,
  'title': instance.title,
  'natureOfProject': instance.natureOfProject,
  'description': instance.description,
  'innovationFocus': instance.innovationFocus,
  'prototypeStage': instance.prototypeStage,
  'testingRequirements': instance.testingRequirements,
  'commercializationPlan': instance.commercializationPlan,
  'startDate': instance.startDate?.toIso8601String(),
  'endDate': instance.endDate?.toIso8601String(),
  'createdAt': instance.createdAt?.toIso8601String(),
};
