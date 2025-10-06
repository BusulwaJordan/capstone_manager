// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Equipment _$EquipmentFromJson(Map<String, dynamic> json) => _Equipment(
  equipmentId: json['equipmentId'] as String,
  facilityId: json['facilityId'] as String,
  name: json['name'] as String,
  capabilities: json['capabilities'] as String,
  description: json['description'] as String,
  inventoryCode: json['inventoryCode'] as String,
  usageDomain: json['usageDomain'] as String,
  supportPhase: json['supportPhase'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$EquipmentToJson(_Equipment instance) =>
    <String, dynamic>{
      'equipmentId': instance.equipmentId,
      'facilityId': instance.facilityId,
      'name': instance.name,
      'capabilities': instance.capabilities,
      'description': instance.description,
      'inventoryCode': instance.inventoryCode,
      'usageDomain': instance.usageDomain,
      'supportPhase': instance.supportPhase,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
