// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ParticipantList)
const participantListProvider = ParticipantListProvider._();

final class ParticipantListProvider
    extends $AsyncNotifierProvider<ParticipantList, List<Participant>> {
  const ParticipantListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'participantListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$participantListHash();

  @$internal
  @override
  ParticipantList create() => ParticipantList();
}

String _$participantListHash() => r'3a6b7736f272f994199482cdf3964490e6c1b3b7';

abstract class _$ParticipantList extends $AsyncNotifier<List<Participant>> {
  FutureOr<List<Participant>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<Participant>>, List<Participant>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Participant>>, List<Participant>>,
              AsyncValue<List<Participant>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(participantProjects)
const participantProjectsProvider = ParticipantProjectsFamily._();

final class ParticipantProjectsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Project>>,
          List<Project>,
          FutureOr<List<Project>>
        >
    with $FutureModifier<List<Project>>, $FutureProvider<List<Project>> {
  const ParticipantProjectsProvider._({
    required ParticipantProjectsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'participantProjectsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$participantProjectsHash();

  @override
  String toString() {
    return r'participantProjectsProvider'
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
    return participantProjects(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ParticipantProjectsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$participantProjectsHash() =>
    r'7ab55c08e2976a1fc19d565191f039d2a7dc2173';

final class ParticipantProjectsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Project>>, String> {
  const ParticipantProjectsFamily._()
    : super(
        retry: null,
        name: r'participantProjectsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ParticipantProjectsProvider call(String participantId) =>
      ParticipantProjectsProvider._(argument: participantId, from: this);

  @override
  String toString() => r'participantProjectsProvider';
}

@ProviderFor(participantDetail)
const participantDetailProvider = ParticipantDetailFamily._();

final class ParticipantDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<Participant>,
          Participant,
          FutureOr<Participant>
        >
    with $FutureModifier<Participant>, $FutureProvider<Participant> {
  const ParticipantDetailProvider._({
    required ParticipantDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'participantDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$participantDetailHash();

  @override
  String toString() {
    return r'participantDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Participant> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Participant> create(Ref ref) {
    final argument = this.argument as String;
    return participantDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ParticipantDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$participantDetailHash() => r'b8c476a27fd92c43a05cf4c6a834ada6c0deb208';

final class ParticipantDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Participant>, String> {
  const ParticipantDetailFamily._()
    : super(
        retry: null,
        name: r'participantDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ParticipantDetailProvider call(String participantId) =>
      ParticipantDetailProvider._(argument: participantId, from: this);

  @override
  String toString() => r'participantDetailProvider';
}
