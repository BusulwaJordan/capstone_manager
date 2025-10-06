import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_model.freezed.dart';
part 'service_model.g.dart';

@freezed
abstract class Service with _$Service {
  const factory Service({
    required String serviceId,
    required String facilityId,
    required String name,
    required String description,
    required String category,
    required String skillType,
    DateTime? createdAt,
  }) = _Service;

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);
}

// date helpers removed (not used)
