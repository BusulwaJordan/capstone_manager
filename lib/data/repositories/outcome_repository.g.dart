// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outcome_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(outcomeRepository)
const outcomeRepositoryProvider = OutcomeRepositoryProvider._();

final class OutcomeRepositoryProvider
    extends
        $FunctionalProvider<
          OutcomeRepository,
          OutcomeRepository,
          OutcomeRepository
        >
    with $Provider<OutcomeRepository> {
  const OutcomeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outcomeRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outcomeRepositoryHash();

  @$internal
  @override
  $ProviderElement<OutcomeRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutcomeRepository create(Ref ref) {
    return outcomeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutcomeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutcomeRepository>(value),
    );
  }
}

String _$outcomeRepositoryHash() => r'919fb1c495b452dc3336f4413b044b2124d346e9';
