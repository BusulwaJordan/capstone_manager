import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:capstone_manager/data/models/participant_model.dart';
import 'package:capstone_manager/data/models/project_model.dart';
import 'package:capstone_manager/data/repositories/participant_repository.dart';

part 'participant_provider.g.dart';

@riverpod
class ParticipantList extends _$ParticipantList {
  @override
  Future<List<Participant>> build() async {
    return _fetchParticipants();
  }

  Future<List<Participant>> _fetchParticipants() async {
    final repository = ref.read(participantRepositoryProvider);
    return await repository.getAllParticipants();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_fetchParticipants);
  }

  Future<void> addParticipant(Participant participant) async {
    final repository = ref.read(participantRepositoryProvider);
    await repository.createParticipant(participant);
    await refresh();
  }

  Future<void> updateParticipant(Participant participant) async {
    final repository = ref.read(participantRepositoryProvider);
    await repository.updateParticipant(participant);
    await refresh();
  }

  Future<void> deleteParticipant(String participantId) async {
    final repository = ref.read(participantRepositoryProvider);
    await repository.deleteParticipant(participantId);
    await refresh();
  }
}

@riverpod
Future<List<Project>> participantProjects(Ref ref, String participantId) async {
  final repository = ref.read(participantRepositoryProvider);
  return await repository.getParticipantProjects(participantId);
}

@riverpod
Future<Participant> participantDetail(Ref ref, String participantId) async {
  final repository = ref.read(participantRepositoryProvider);
  return await repository.getParticipantById(participantId);
}
