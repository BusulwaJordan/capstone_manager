// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outcome_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProjectOutcomes)
const projectOutcomesProvider = ProjectOutcomesFamily._();

final class ProjectOutcomesProvider
    extends $AsyncNotifierProvider<ProjectOutcomes, List<Outcome>> {
  const ProjectOutcomesProvider._({
    required ProjectOutcomesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'projectOutcomesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectOutcomesHash();

  @override
  String toString() {
    return r'projectOutcomesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProjectOutcomes create() => ProjectOutcomes();

  @override
  bool operator ==(Object other) {
    return other is ProjectOutcomesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectOutcomesHash() => r'96f46f48e910d9ca5a6d95e6423fe42e480d8aec';

final class ProjectOutcomesFamily extends $Family
    with
        $ClassFamilyOverride<
          ProjectOutcomes,
          AsyncValue<List<Outcome>>,
          List<Outcome>,
          FutureOr<List<Outcome>>,
          String
        > {
  const ProjectOutcomesFamily._()
    : super(
        retry: null,
        name: r'projectOutcomesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectOutcomesProvider call(String projectId) =>
      ProjectOutcomesProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectOutcomesProvider';
}

abstract class _$ProjectOutcomes extends $AsyncNotifier<List<Outcome>> {
  late final _$args = ref.$arg as String;
  String get projectId => _$args;

  FutureOr<List<Outcome>> build(String projectId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<List<Outcome>>, List<Outcome>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Outcome>>, List<Outcome>>,
              AsyncValue<List<Outcome>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
