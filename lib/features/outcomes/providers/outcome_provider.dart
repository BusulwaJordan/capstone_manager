import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:capstone_manager/data/models/outcome_model.dart';
import 'package:capstone_manager/data/repositories/outcome_repository.dart';

part 'outcome_provider.g.dart';

@riverpod
class ProjectOutcomes extends _$ProjectOutcomes {
  @override
  Future<List<Outcome>> build(String projectId) async {
    return _fetchOutcomes(projectId);
  }

  Future<List<Outcome>> _fetchOutcomes(String projectId) async {
    final repository = ref.read(outcomeRepositoryProvider);
    return await repository.getProjectOutcomes(projectId);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    // use the generated family arg via ref.$arg
    final projectId = ref.$arg as String;
    state = await AsyncValue.guard(() => _fetchOutcomes(projectId));
  }

  Future<void> addOutcome(Outcome outcome) async {
    final repository = ref.read(outcomeRepositoryProvider);
    await repository.createOutcome(outcome);
    await refresh();
  }

  Future<void> updateOutcome(Outcome outcome) async {
    final repository = ref.read(outcomeRepositoryProvider);
    await repository.updateOutcome(outcome);
    await refresh();
  }

  Future<void> deleteOutcome(String outcomeId) async {
    final repository = ref.read(outcomeRepositoryProvider);
    await repository.deleteOutcome(outcomeId);
    await refresh();
  }

  Future<String> uploadFile(
    String projectId,
    String fileName,
    List<int> fileBytes,
  ) async {
    final repository = ref.read(outcomeRepositoryProvider);
    return await repository.uploadOutcomeFile(projectId, fileName, fileBytes);
  }
}
