import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:capstone_manager/data/models/project_model.dart';
import 'package:capstone_manager/data/models/project_participant_model.dart';
import 'package:capstone_manager/data/repositories/project_repository.dart';

part 'project_provider.g.dart';

@riverpod
class ProjectList extends _$ProjectList {
  @override
  Future<List<Project>> build() async {
    return _fetchProjects();
  }

  Future<List<Project>> _fetchProjects() async {
    final repository = ref.read(projectRepositoryProvider);
    return await repository.getAllProjects();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_fetchProjects);
  }

  Future<void> addProject(Project project) async {
    final repository = ref.read(projectRepositoryProvider);
    await repository.createProject(project);
    await refresh();
  }

  Future<void> updateProject(Project project) async {
    final repository = ref.read(projectRepositoryProvider);
    await repository.updateProject(project);
    await refresh();
  }

  Future<void> deleteProject(String projectId) async {
    final repository = ref.read(projectRepositoryProvider);
    await repository.deleteProject(projectId);
    await refresh();
  }
}

@riverpod
class ProjectParticipants extends _$ProjectParticipants {
  @override
  Future<List<ProjectParticipant>> build(String projectId) async {
    return _fetchParticipants(projectId);
  }

  Future<List<ProjectParticipant>> _fetchParticipants(String projectId) async {
    final repository = ref.read(projectRepositoryProvider);
    return await repository.getProjectParticipants(projectId);
  }

  Future<void> assignParticipant(ProjectParticipant assignment) async {
    final repository = ref.read(projectRepositoryProvider);
    await repository.assignParticipantToProject(assignment);
    await refresh();
  }

  Future<void> removeParticipant(String projectId, String participantId) async {
    final repository = ref.read(projectRepositoryProvider);
    await repository.removeParticipantFromProject(projectId, participantId);
    await refresh();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final projectId = ref.$arg as String;
    state = await AsyncValue.guard(() => _fetchParticipants(projectId));
  }
}

@riverpod
Future<Project> projectDetail(Ref ref, String projectId) async {
  final repository = ref.read(projectRepositoryProvider);
  return await repository.getProjectById(projectId);
}

@riverpod
Future<List<Project>> facilityProjectsList(Ref ref, String facilityId) async {
  final repository = ref.read(projectRepositoryProvider);
  return await repository.getFacilityProjects(facilityId);
}

@riverpod
Future<List<Project>> programProjectsList(Ref ref, String programId) async {
  final repository = ref.read(projectRepositoryProvider);
  return await repository.getProgramProjects(programId);
}
