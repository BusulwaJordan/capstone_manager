import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_model.freezed.dart';
part 'project_model.g.dart';

@freezed
abstract class Project with _$Project {
  const factory Project({
    required String projectId,
    required String programId,
    required String facilityId,
    required String title,
    required String natureOfProject,
    required String description,
    required String innovationFocus,
    required String prototypeStage,
    required String testingRequirements,
    required String commercializationPlan,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? createdAt,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);
}

// date helpers removed (not used)
