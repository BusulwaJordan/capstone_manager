// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Service _$ServiceFromJson(Map<String, dynamic> json) => _Service(
  serviceId: json['serviceId'] as String,
  facilityId: json['facilityId'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  skillType: json['skillType'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ServiceToJson(_Service instance) => <String, dynamic>{
  'serviceId': instance.serviceId,
  'facilityId': instance.facilityId,
  'name': instance.name,
  'description': instance.description,
  'category': instance.category,
  'skillType': instance.skillType,
  'createdAt': instance.createdAt?.toIso8601String(),
};
