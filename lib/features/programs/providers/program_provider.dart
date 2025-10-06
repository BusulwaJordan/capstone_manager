import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:capstone_manager/data/models/program_model.dart';
import 'package:capstone_manager/data/repositories/program_repository.dart';

part 'program_provider.g.dart';

@riverpod
class ProgramList extends _$ProgramList {
  @override
  Future<List<Program>> build() async {
    return _fetchPrograms();
  }

  Future<List<Program>> _fetchPrograms() async {
    final repository = ref.read(programRepositoryProvider);
    return await repository.getAllPrograms();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_fetchPrograms);
  }

  Future<void> addProgram(Program program) async {
    final repository = ref.read(programRepositoryProvider);
    await repository.createProgram(program);
    await refresh();
  }

  Future<void> updateProgram(Program program) async {
    final repository = ref.read(programRepositoryProvider);
    await repository.updateProgram(program);
    await refresh();
  }

  Future<void> deleteProgram(String programId) async {
    final repository = ref.read(programRepositoryProvider);
    await repository.deleteProgram(programId);
    await refresh();
  }
}

@riverpod
Future<Program> programDetail(Ref ref, String programId) async {
  final repository = ref.read(programRepositoryProvider);
  return await repository.getProgramById(programId);
}

// Program projects provider is provided by the projects feature
