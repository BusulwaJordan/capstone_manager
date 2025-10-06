// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProjectList)
const projectListProvider = ProjectListProvider._();

final class ProjectListProvider
    extends $AsyncNotifierProvider<ProjectList, List<Project>> {
  const ProjectListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'projectListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$projectListHash();

  @$internal
  @override
  ProjectList create() => ProjectList();
}

String _$projectListHash() => r'89797ac2abf1f3e759f3940a279e89cd6a01ac83';

abstract class _$ProjectList extends $AsyncNotifier<List<Project>> {
  FutureOr<List<Project>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Project>>, List<Project>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Project>>, List<Project>>,
              AsyncValue<List<Project>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(ProjectParticipants)
const projectParticipantsProvider = ProjectParticipantsFamily._();

final class ProjectParticipantsProvider
    extends
        $AsyncNotifierProvider<ProjectParticipants, List<ProjectParticipant>> {
  const ProjectParticipantsProvider._({
    required ProjectParticipantsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'projectParticipantsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectParticipantsHash();

  @override
  String toString() {
    return r'projectParticipantsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProjectParticipants create() => ProjectParticipants();

  @override
  bool operator ==(Object other) {
    return other is ProjectParticipantsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectParticipantsHash() =>
    r'e6c95cdff5043f6a49bb4cc67717243d06f3b821';

final class ProjectParticipantsFamily extends $Family
    with
        $ClassFamilyOverride<
          ProjectParticipants,
          AsyncValue<List<ProjectParticipant>>,
          List<ProjectParticipant>,
          FutureOr<List<ProjectParticipant>>,
          String
        > {
  const ProjectParticipantsFamily._()
    : super(
        retry: null,
        name: r'projectParticipantsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectParticipantsProvider call(String projectId) =>
      ProjectParticipantsProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectParticipantsProvider';
}

abstract class _$ProjectParticipants
    extends $AsyncNotifier<List<ProjectParticipant>> {
  late final _$args = ref.$arg as String;
  String get projectId => _$args;

  FutureOr<List<ProjectParticipant>> build(String projectId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<ProjectParticipant>>,
              List<ProjectParticipant>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ProjectParticipant>>,
                List<ProjectParticipant>
              >,
              AsyncValue<List<ProjectParticipant>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(projectDetail)
const projectDetailProvider = ProjectDetailFamily._();

final class ProjectDetailProvider
    extends $FunctionalProvider<AsyncValue<Project>, Project, FutureOr<Project>>
    with $FutureModifier<Project>, $FutureProvider<Project> {
  const ProjectDetailProvider._({
    required ProjectDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'projectDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectDetailHash();

  @override
  String toString() {
    return r'projectDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Project> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Project> create(Ref ref) {
    final argument = this.argument as String;
    return projectDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectDetailHash() => r'4717aebe82728b2dd4afcd9f8b7ad37f00d821a7';

final class ProjectDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Project>, String> {
  const ProjectDetailFamily._()
    : super(
        retry: null,
        name: r'projectDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProjectDetailProvider call(String projectId) =>
      ProjectDetailProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectDetailProvider';
}

@ProviderFor(facilityProjectsList)
const facilityProjectsListProvider = FacilityProjectsListFamily._();

final class FacilityProjectsListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Project>>,
          List<Project>,
          FutureOr<List<Project>>
        >
    with $FutureModifier<List<Project>>, $FutureProvider<List<Project>> {
  const FacilityProjectsListProvider._({
    required FacilityProjectsListFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'facilityProjectsListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$facilityProjectsListHash();

  @override
  String toString() {
    return r'facilityProjectsListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Project>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Project>> create(Ref ref) {
    final argument = this.argument as String;
    return facilityProjectsList(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FacilityProjectsListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$facilityProjectsListHash() =>
    r'c782f6793a07f90ba2d04fd3e51d08794059c25f';

final class FacilityProjectsListFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Project>>, String> {
  const FacilityProjectsListFamily._()
    : super(
        retry: null,
        name: r'facilityProjectsListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FacilityProjectsListProvider call(String facilityId) =>
      FacilityProjectsListProvider._(argument: facilityId, from: this);

  @override
  String toString() => r'facilityProjectsListProvider';
}

@ProviderFor(programProjectsList)
const programProjectsListProvider = ProgramProjectsListFamily._();

final class ProgramProjectsListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Project>>,
          List<Project>,
          FutureOr<List<Project>>
        >
    with $FutureModifier<List<Project>>, $FutureProvider<List<Project>> {
  const ProgramProjectsListProvider._({
    required ProgramProjectsListFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'programProjectsListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$programProjectsListHash();

  @override
  String toString() {
    return r'programProjectsListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Project>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Project>> create(Ref ref) {
    final argument = this.argument as String;
    return programProjectsList(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProgramProjectsListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$programProjectsListHash() =>
    r'5d003a1141f110e63bd6041fcd7ac4dc16e28458';

final class ProgramProjectsListFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Project>>, String> {
  const ProgramProjectsListFamily._()
    : super(
        retry: null,
        name: r'programProjectsListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProgramProjectsListProvider call(String programId) =>
      ProgramProjectsListProvider._(argument: programId, from: this);

  @override
  String toString() => r'programProjectsListProvider';
}
