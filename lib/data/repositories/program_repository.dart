import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../datasources/supabase_client.dart';
import '../models/program_model.dart';
import '../models/project_model.dart';

part 'program_repository.g.dart';

@riverpod
ProgramRepository programRepository(Ref ref) {
  return ProgramRepository();
}

class ProgramRepository {
  final _client = SupabaseClient.instance.client;

  Future<List<Program>> getAllPrograms() async {
    final response = await _client
        .from('programs')
        .select()
        .order('created_at', ascending: false);
    return (response as List)
        .map((json) => Program.fromJson(_normalizeProgramJson(json)))
        .toList();
  }

  Future<Program> getProgramById(String programId) async {
    final response = await _client
        .from('programs')
        .select()
        .eq('program_id', programId)
        .single();

    return Program.fromJson(_normalizeProgramJson(response));
  }

  Future<Program> createProgram(Program program) async {
    final payload = {
      'name': program.name,
      'description': program.description,
      'national_alignment': program.nationalAlignment,
      'focus_areas': program.focusAreas,
      'phases': program.phases,
    };

    final response = await _client
        .from('programs')
        .insert(payload)
        .select()
        .single();

    return Program.fromJson(_normalizeProgramJson(response));
  }

  Future<Program> updateProgram(Program program) async {
    final payload = {
      'name': program.name,
      'description': program.description,
      'national_alignment': program.nationalAlignment,
      'focus_areas': program.focusAreas,
      'phases': program.phases,
    };

    final response = await _client
        .from('programs')
        .update(payload)
        .eq('program_id', program.programId)
        .select()
        .single();

    return Program.fromJson(_normalizeProgramJson(response));
  }

  Future<void> deleteProgram(String programId) async {
    await _client.from('programs').delete().eq('program_id', programId);
  }

  Future<List<Project>> getProgramProjects(String programId) async {
    final response = await _client
        .from('projects')
        .select()
        .eq('program_id', programId)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => Project.fromJson(json['projects'] ?? json))
        .toList();
  }

  Map<String, dynamic> _normalizeProgramJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);
    final m = Map<String, dynamic>.from(json);

    // Safe string extraction
    final programId = (m['program_id'] ?? m['programId'] ?? '').toString();
    final name = (m['name'] ?? '').toString();
    final description = (m['description'] ?? '').toString();
    final nationalAlignment =
        (m['national_alignment'] ?? m['nationalAlignment'] ?? '').toString();

    // Normalize lists (focus_areas and phases) to List<String>
    List<String> focusAreas = [];
    final fa = m['focus_areas'] ?? m['focusAreas'];
    if (fa is List) {
      focusAreas = fa
          .map((e) => e?.toString() ?? '')
          .where((s) => s.isNotEmpty)
          .toList();
    }

    List<String> phases = [];
    final ph = m['phases'] ?? m['phases'];
    if (ph is List) {
      phases = ph
          .map((e) => e?.toString() ?? '')
          .where((s) => s.isNotEmpty)
          .toList();
    }

    final createdAt = m['created_at'] ?? m['createdAt'];
    final updatedAt = m['updated_at'] ?? m['updatedAt'];

    return {
      'programId': programId,
      'name': name,
      'description': description,
      'nationalAlignment': nationalAlignment,
      'focusAreas': focusAreas,
      'phases': phases,
      'createdAt': createdAt?.toString(),
      'updatedAt': updatedAt?.toString(),
    };
  }
}
