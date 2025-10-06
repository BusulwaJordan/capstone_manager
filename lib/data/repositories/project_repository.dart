import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../datasources/supabase_client.dart';
import '../models/project_model.dart';
import '../models/project_participant_model.dart';

part 'project_repository.g.dart';

@riverpod
ProjectRepository projectRepository(Ref ref) {
  return ProjectRepository();
}

class ProjectRepository {
  final _client = SupabaseClient.instance.client;

  Future<List<Project>> getAllProjects() async {
    final response = await _client
        .from('projects')
        .select('''
          *,
          programs(name),
          facilities(name)
        ''')
        .order('created_at', ascending: false);
    return (response as List)
        .map((json) => Project.fromJson(_normalizeProjectJson(json)))
        .toList();
  }

  Future<Project> getProjectById(String projectId) async {
    final response = await _client
        .from('projects')
        .select('''
          *,
          programs(name, description),
          facilities(name, location)
        ''')
        .eq('project_id', projectId)
        .single();
    return Project.fromJson(_normalizeProjectJson(response));
  }

  Future<Project> createProject(Project project) async {
    final payload = {
      if (project.programId.isNotEmpty) 'program_id': project.programId,
      if (project.facilityId.isNotEmpty) 'facility_id': project.facilityId,
      'title': project.title,
      'nature_of_project': project.natureOfProject,
      'description': project.description,
      'innovation_focus': project.innovationFocus,
      'prototype_stage': project.prototypeStage,
      'testing_requirements': project.testingRequirements,
      'commercialization_plan': project.commercializationPlan,
      if (project.startDate != null)
        'start_date': project.startDate!.toIso8601String(),
      if (project.endDate != null)
        'end_date': project.endDate!.toIso8601String(),
    };

    final response = await _client
        .from('projects')
        .insert(payload)
        .select()
        .single();

    return Project.fromJson(_normalizeProjectJson(response));
  }

  Future<Project> updateProject(Project project) async {
    final payload = {
      if (project.programId.isNotEmpty) 'program_id': project.programId,
      if (project.facilityId.isNotEmpty) 'facility_id': project.facilityId,
      'title': project.title,
      'nature_of_project': project.natureOfProject,
      'description': project.description,
      'innovation_focus': project.innovationFocus,
      'prototype_stage': project.prototypeStage,
      'testing_requirements': project.testingRequirements,
      'commercialization_plan': project.commercializationPlan,
      if (project.startDate != null)
        'start_date': project.startDate!.toIso8601String(),
      if (project.endDate != null)
        'end_date': project.endDate!.toIso8601String(),
    };

    final response = await _client
        .from('projects')
        .update(payload)
        .eq('project_id', project.projectId)
        .select()
        .single();

    return Project.fromJson(_normalizeProjectJson(response));
  }

  Future<void> deleteProject(String projectId) async {
    await _client.from('projects').delete().eq('project_id', projectId);
  }

  // Project Participants
  Future<List<ProjectParticipant>> getProjectParticipants(
    String projectId,
  ) async {
    final response = await _client
        .from('project_participants')
        .select('''
          *,
          participants(full_name, email, affiliation)
        ''')
        .eq('project_id', projectId);

    return (response as List).map((json) {
      // project_participants returns a nested participants map and snake_case keys
      final Map<String, dynamic> row = Map<String, dynamic>.from(json);
      if (row.containsKey('participants') && row['participants'] is Map) {
        row['participants'] = Map<String, dynamic>.from(row['participants']);
      }
      final normalized = _normalizeProjectParticipantJson(row);
      return ProjectParticipant.fromJson(normalized);
    }).toList();
  }

  /// Normalize snake_case keys from Supabase to the camelCase keys expected
  /// by the generated ProjectParticipant.fromJson.
  Map<String, dynamic> _normalizeProjectParticipantJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);
    final Map<String, dynamic> m = Map<String, dynamic>.from(json);
    final Map<String, dynamic> out = {};

    out['projectId'] = (m['project_id'] ?? m['projectId'] ?? '').toString();
    out['participantId'] = (m['participant_id'] ?? m['participantId'] ?? '')
        .toString();
    out['roleOnProject'] = (m['role_on_project'] ?? m['roleOnProject'] ?? '')
        .toString();
    out['skillRole'] = (m['skill_role'] ?? m['skillRole'] ?? '').toString();
    out['createdAt'] = (m['created_at'] ?? m['createdAt'])?.toString();

    // Preserve nested participant record if present
    if (m.containsKey('participants') &&
        m['participants'] is Map<String, dynamic>) {
      out['participants'] = m['participants'];
    }

    return out;
  }

  Future<void> assignParticipantToProject(ProjectParticipant assignment) async {
    // prevent duplicate assignments which violate the primary key constraint
    final existing = await _client
        .from('project_participants')
        .select('project_id')
        .eq('project_id', assignment.projectId)
        .eq('participant_id', assignment.participantId)
        .maybeSingle();

    if (existing != null) {
      throw Exception('Participant is already assigned to this project');
    }

    final payload = {
      'project_id': assignment.projectId,
      'participant_id': assignment.participantId,
      'role_on_project': assignment.roleOnProject,
      'skill_role': assignment.skillRole,
      if (assignment.createdAt != null)
        'created_at': assignment.createdAt!.toIso8601String(),
    };

    await _client.from('project_participants').insert(payload);
  }

  Future<void> removeParticipantFromProject(
    String projectId,
    String participantId,
  ) async {
    await _client
        .from('project_participants')
        .delete()
        .eq('project_id', projectId)
        .eq('participant_id', participantId);
  }

  // Get projects by facility
  Future<List<Project>> getFacilityProjects(String facilityId) async {
    final response = await _client
        .from('projects')
        .select()
        .eq('facility_id', facilityId)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => Project.fromJson(_normalizeProjectJson(json)))
        .toList();
  }

  // Get projects by program
  Future<List<Project>> getProgramProjects(String programId) async {
    final response = await _client
        .from('projects')
        .select()
        .eq('program_id', programId)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => Project.fromJson(_normalizeProjectJson(json)))
        .toList();
  }

  // Supabase returns snake_case keys; convert to camelCase expected by model's fromJson
  Map<String, dynamic> _normalizeProjectJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);

    final Map<String, dynamic> m = Map<String, dynamic>.from(json);

    Map<String, dynamic> out = {};
    out['projectId'] = (m['project_id'] ?? m['projectId'] ?? '').toString();
    out['programId'] = (m['program_id'] ?? m['programId'] ?? '').toString();
    out['facilityId'] = (m['facility_id'] ?? m['facilityId'] ?? '').toString();
    out['title'] = (m['title'] ?? '').toString();
    out['natureOfProject'] =
        (m['nature_of_project'] ?? m['natureOfProject'] ?? '').toString();
    out['description'] = (m['description'] ?? '').toString();
    out['innovationFocus'] =
        (m['innovation_focus'] ?? m['innovationFocus'] ?? '').toString();
    out['prototypeStage'] = (m['prototype_stage'] ?? m['prototypeStage'] ?? '')
        .toString();
    out['testingRequirements'] =
        (m['testing_requirements'] ?? m['testingRequirements'] ?? '')
            .toString();
    out['commercializationPlan'] =
        (m['commercialization_plan'] ?? m['commercializationPlan'] ?? '')
            .toString();
    out['startDate'] = (m['start_date'] ?? m['startDate'])?.toString();
    out['endDate'] = (m['end_date'] ?? m['endDate'])?.toString();
    out['createdAt'] = (m['created_at'] ?? m['createdAt'])?.toString();

    // preserve nested relations if present
    if (m.containsKey('programs') && m['programs'] is Map<String, dynamic>) {
      out['programs'] = m['programs'];
    }
    if (m.containsKey('facilities') &&
        m['facilities'] is Map<String, dynamic>) {
      out['facilities'] = m['facilities'];
    }

    return out;
  }
}
