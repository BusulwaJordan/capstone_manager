// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProgramList)
const programListProvider = ProgramListProvider._();

final class ProgramListProvider
    extends $AsyncNotifierProvider<ProgramList, List<Program>> {
  const ProgramListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'programListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$programListHash();

  @$internal
  @override
  ProgramList create() => ProgramList();
}

String _$programListHash() => r'd5c3baef5e7f66ae7df2d76928be853283136162';

abstract class _$ProgramList extends $AsyncNotifier<List<Program>> {
  FutureOr<List<Program>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Program>>, List<Program>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Program>>, List<Program>>,
              AsyncValue<List<Program>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(programDetail)
const programDetailProvider = ProgramDetailFamily._();

final class ProgramDetailProvider
    extends $FunctionalProvider<AsyncValue<Program>, Program, FutureOr<Program>>
    with $FutureModifier<Program>, $FutureProvider<Program> {
  const ProgramDetailProvider._({
    required ProgramDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'programDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$programDetailHash();

  @override
  String toString() {
    return r'programDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Program> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Program> create(Ref ref) {
    final argument = this.argument as String;
    return programDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProgramDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$programDetailHash() => r'a106a98b2442c2c00d9e30a1d9aa44fe3e46b4cb';

final class ProgramDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Program>, String> {
  const ProgramDetailFamily._()
    : super(
        retry: null,
        name: r'programDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProgramDetailProvider call(String programId) =>
      ProgramDetailProvider._(argument: programId, from: this);

  @override
  String toString() => r'programDetailProvider';
}
