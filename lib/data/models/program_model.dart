import 'package:freezed_annotation/freezed_annotation.dart';

part 'program_model.freezed.dart';
part 'program_model.g.dart';

@freezed
abstract class Program with _$Program {
  const factory Program({
    required String programId,
    required String name,
    required String description,
    required String nationalAlignment,
    required List<String> focusAreas,
    required List<String> phases,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Program;

  factory Program.fromJson(Map<String, dynamic> json) =>
      _$ProgramFromJson(json);
}

// date helpers removed (not used)
