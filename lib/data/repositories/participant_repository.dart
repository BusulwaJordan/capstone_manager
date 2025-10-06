import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../datasources/supabase_client.dart';
import '../models/participant_model.dart';
import '../models/project_model.dart';

part 'participant_repository.g.dart';

@riverpod
ParticipantRepository participantRepository(Ref ref) {
  return ParticipantRepository();
}

class ParticipantRepository {
  final _client = SupabaseClient.instance.client;

  Future<List<Participant>> getAllParticipants() async {
    final response = await _client
        .from('participants')
        .select()
        .order('created_at', ascending: false);
    return (response as List)
        .map((json) => Participant.fromJson(_normalizeParticipantJson(json)))
        .toList();
  }

  Future<Participant> getParticipantById(String participantId) async {
    final response = await _client
        .from('participants')
        .select()
        .eq('participant_id', participantId)
        .single();

    return Participant.fromJson(_normalizeParticipantJson(response));
  }

  Future<Participant> createParticipant(Participant participant) async {
    final payload = {
      'full_name': participant.fullName,
      'email': participant.email,
      'affiliation': participant.affiliation,
      'specialization': participant.specialization,
      'cross_skill_trained': participant.crossSkillTrained,
      'institution': participant.institution,
    };

    final response = await _client
        .from('participants')
        .insert(payload)
        .select()
        .single();

    return Participant.fromJson(_normalizeParticipantJson(response));
  }

  Future<Participant> updateParticipant(Participant participant) async {
    final payload = {
      'full_name': participant.fullName,
      'email': participant.email,
      'affiliation': participant.affiliation,
      'specialization': participant.specialization,
      'cross_skill_trained': participant.crossSkillTrained,
      'institution': participant.institution,
    };

    final response = await _client
        .from('participants')
        .update(payload)
        .eq('participant_id', participant.participantId)
        .select()
        .single();

    return Participant.fromJson(_normalizeParticipantJson(response));
  }

  Future<void> deleteParticipant(String participantId) async {
    await _client
        .from('participants')
        .delete()
        .eq('participant_id', participantId);
  }

  Future<List<Project>> getParticipantProjects(String participantId) async {
    final response = await _client
        .from('project_participants')
        .select('''
          projects(*, programs(name), facilities(name))
        ''')
        .eq('participant_id', participantId);
    return (response as List)
        .map((json) {
          final proj = json['projects'];
          if (proj == null) return null;
          return Project.fromJson(_normalizeProjectJson(proj));
        })
        .whereType<Project>()
        .toList();
  }

  // Normalize project JSON returned when joined via project_participants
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

  Map<String, dynamic> _normalizeParticipantJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);
    final m = Map<String, dynamic>.from(json);
    final participantId = (m['participant_id'] ?? m['participantId'] ?? '')
        .toString();
    final fullName = (m['full_name'] ?? m['fullName'] ?? '').toString();
    final email = (m['email'] ?? '').toString();
    final affiliation = (m['affiliation'] ?? '').toString();
    final specialization = (m['specialization'] ?? '').toString();
    final crossSkillTrainedRaw =
        m['cross_skill_trained'] ?? m['crossSkillTrained'] ?? false;
    final crossSkillTrained = crossSkillTrainedRaw is bool
        ? crossSkillTrainedRaw
        : (crossSkillTrainedRaw?.toString().toLowerCase() == 'true');
    final institution = (m['institution'] ?? '').toString();

    return {
      'participantId': participantId,
      'fullName': fullName,
      'email': email,
      'affiliation': affiliation,
      'specialization': specialization,
      'crossSkillTrained': crossSkillTrained,
      'institution': institution,
      'createdAt': (m['created_at'] ?? m['createdAt'])?.toString(),
      'updatedAt': (m['updated_at'] ?? m['updatedAt'])?.toString(),
    };
  }
}
