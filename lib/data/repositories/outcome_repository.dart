import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../datasources/supabase_client.dart';
import '../models/outcome_model.dart';

part 'outcome_repository.g.dart';

@riverpod
OutcomeRepository outcomeRepository(Ref ref) {
  return OutcomeRepository();
}

class OutcomeRepository {
  final _client = SupabaseClient.instance.client;

  Future<List<Outcome>> getProjectOutcomes(String projectId) async {
    final response = await _client
        .from('outcomes')
        .select()
        .eq('project_id', projectId)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => Outcome.fromJson(_normalizeOutcomeJson(json)))
        .toList();
  }

  Future<Outcome> createOutcome(Outcome outcome) async {
    final payload = {
      'project_id': outcome.projectId,
      'title': outcome.title,
      'description': outcome.description,
      'artifact_link': outcome.artifactLink,
      'outcome_type': outcome.outcomeType,
      'quality_certification': outcome.qualityCertification,
      'commercialization_status': outcome.commercializationStatus,
    };

    final response = await _client
        .from('outcomes')
        .insert(payload)
        .select()
        .single();

    return Outcome.fromJson(_normalizeOutcomeJson(response));
  }

  Future<Outcome> updateOutcome(Outcome outcome) async {
    final payload = {
      'title': outcome.title,
      'description': outcome.description,
      'artifact_link': outcome.artifactLink,
      'outcome_type': outcome.outcomeType,
      'quality_certification': outcome.qualityCertification,
      'commercialization_status': outcome.commercializationStatus,
    };

    final response = await _client
        .from('outcomes')
        .update(payload)
        .eq('outcome_id', outcome.outcomeId)
        .select()
        .single();

    return Outcome.fromJson(_normalizeOutcomeJson(response));
  }

  Future<void> deleteOutcome(String outcomeId) async {
    await _client.from('outcomes').delete().eq('outcome_id', outcomeId);
  }

  // File upload to Supabase Storage
  Future<String> uploadOutcomeFile(
    String projectId,
    String fileName,
    List<int> fileBytes,
  ) async {
    final storage = SupabaseClient.storage;
    final filePath = 'outcomes/$projectId/$fileName';

    await storage.from('outcomes').uploadBinary(filePath, fileBytes);

    return storage.from('outcomes').getPublicUrl(filePath);
  }

  Map<String, dynamic> _normalizeOutcomeJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);
    final m = Map<String, dynamic>.from(json);

    return {
      'outcomeId': (m['outcome_id'] ?? m['outcomeId'] ?? '').toString(),
      'projectId': (m['project_id'] ?? m['projectId'] ?? '').toString(),
      'title': (m['title'] ?? '').toString(),
      'description': (m['description'] ?? '').toString(),
      'artifactLink': (m['artifact_link'] ?? m['artifactLink'])?.toString(),
      'outcomeType': (m['outcome_type'] ?? m['outcomeType'] ?? '').toString(),
      'qualityCertification':
          (m['quality_certification'] ?? m['qualityCertification'])?.toString(),
      'commercializationStatus':
          (m['commercialization_status'] ?? m['commercializationStatus'] ?? '')
              .toString(),
      'createdAt': (m['created_at'] ?? m['createdAt'])?.toString(),
    };
  }
}
