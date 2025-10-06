import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_model.freezed.dart';
part 'equipment_model.g.dart';

@freezed
abstract class Equipment with _$Equipment {
  const factory Equipment({
    required String equipmentId,
    required String facilityId,
    required String name,
    required String capabilities,
    required String description,
    required String inventoryCode,
    required String usageDomain,
    required String supportPhase,
    DateTime? createdAt,
  }) = _Equipment;

  factory Equipment.fromJson(Map<String, dynamic> json) =>
      _$EquipmentFromJson(json);
}

// date helpers removed (not used)
