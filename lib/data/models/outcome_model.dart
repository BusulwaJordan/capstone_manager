import 'package:freezed_annotation/freezed_annotation.dart';

part 'outcome_model.freezed.dart';
part 'outcome_model.g.dart';

@freezed
abstract class Outcome with _$Outcome {
  const factory Outcome({
    required String outcomeId,
    required String projectId,
    required String title,
    required String description,
    String? artifactLink,
    required String outcomeType,
    String? qualityCertification,
    required String commercializationStatus,
    DateTime? createdAt,
  }) = _Outcome;

  factory Outcome.fromJson(Map<String, dynamic> json) =>
      _$OutcomeFromJson(json);
}

// date helpers removed (not used)
