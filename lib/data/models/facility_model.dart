import 'package:freezed_annotation/freezed_annotation.dart';

part 'facility_model.freezed.dart';
part 'facility_model.g.dart';

@freezed
abstract class Facility with _$Facility {
  const factory Facility({
    required String facilityId,
    required String name,
    required String location,
    required String description,
    required String partnerOrganization,
    required String facilityType,
    required List<String> capabilities,
    DateTime? createdAt,
  }) = _Facility;

  factory Facility.fromJson(Map<String, dynamic> json) =>
      _$FacilityFromJson(json);
}

// date helpers removed (not used)
