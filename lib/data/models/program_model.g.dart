// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Program _$ProgramFromJson(Map<String, dynamic> json) => _Program(
  programId: json['programId'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  nationalAlignment: json['nationalAlignment'] as String,
  focusAreas: (json['focusAreas'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  phases: (json['phases'] as List<dynamic>).map((e) => e as String).toList(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ProgramToJson(_Program instance) => <String, dynamic>{
  'programId': instance.programId,
  'name': instance.name,
  'description': instance.description,
  'nationalAlignment': instance.nationalAlignment,
  'focusAreas': instance.focusAreas,
  'phases': instance.phases,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
