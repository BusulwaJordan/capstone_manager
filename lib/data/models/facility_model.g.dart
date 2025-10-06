// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Facility _$FacilityFromJson(Map<String, dynamic> json) => _Facility(
  facilityId: json['facilityId'] as String,
  name: json['name'] as String,
  location: json['location'] as String,
  description: json['description'] as String,
  partnerOrganization: json['partnerOrganization'] as String,
  facilityType: json['facilityType'] as String,
  capabilities: (json['capabilities'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$FacilityToJson(_Facility instance) => <String, dynamic>{
  'facilityId': instance.facilityId,
  'name': instance.name,
  'location': instance.location,
  'description': instance.description,
  'partnerOrganization': instance.partnerOrganization,
  'facilityType': instance.facilityType,
  'capabilities': instance.capabilities,
  'createdAt': instance.createdAt?.toIso8601String(),
};
