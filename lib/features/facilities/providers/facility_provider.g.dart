// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FacilityList)
const facilityListProvider = FacilityListProvider._();

final class FacilityListProvider
    extends $AsyncNotifierProvider<FacilityList, List<Facility>> {
  const FacilityListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'facilityListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$facilityListHash();

  @$internal
  @override
  FacilityList create() => FacilityList();
}

String _$facilityListHash() => r'663fd3e44a7cf853703ce93d94bf5e9c6502041d';

abstract class _$FacilityList extends $AsyncNotifier<List<Facility>> {
  FutureOr<List<Facility>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Facility>>, List<Facility>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Facility>>, List<Facility>>,
              AsyncValue<List<Facility>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(FacilityServices)
const facilityServicesProvider = FacilityServicesFamily._();

final class FacilityServicesProvider
    extends $AsyncNotifierProvider<FacilityServices, List<Service>> {
  const FacilityServicesProvider._({
    required FacilityServicesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'facilityServicesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$facilityServicesHash();

  @override
  String toString() {
    return r'facilityServicesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FacilityServices create() => FacilityServices();

  @override
  bool operator ==(Object other) {
    return other is FacilityServicesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$facilityServicesHash() => r'8190e7a62867c2709d49ee7dec7c27b2ac706492';

final class FacilityServicesFamily extends $Family
    with
        $ClassFamilyOverride<
          FacilityServices,
          AsyncValue<List<Service>>,
          List<Service>,
          FutureOr<List<Service>>,
          String
        > {
  const FacilityServicesFamily._()
    : super(
        retry: null,
        name: r'facilityServicesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FacilityServicesProvider call(String facilityId) =>
      FacilityServicesProvider._(argument: facilityId, from: this);

  @override
  String toString() => r'facilityServicesProvider';
}

abstract class _$FacilityServices extends $AsyncNotifier<List<Service>> {
  late final _$args = ref.$arg as String;
  String get facilityId => _$args;

  FutureOr<List<Service>> build(String facilityId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<List<Service>>, List<Service>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Service>>, List<Service>>,
              AsyncValue<List<Service>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(FacilityEquipment)
const facilityEquipmentProvider = FacilityEquipmentFamily._();

final class FacilityEquipmentProvider
    extends $AsyncNotifierProvider<FacilityEquipment, List<Equipment>> {
  const FacilityEquipmentProvider._({
    required FacilityEquipmentFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'facilityEquipmentProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$facilityEquipmentHash();

  @override
  String toString() {
    return r'facilityEquipmentProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FacilityEquipment create() => FacilityEquipment();

  @override
  bool operator ==(Object other) {
    return other is FacilityEquipmentProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$facilityEquipmentHash() => r'f707e795622f0ca9dc652afa254fbef988ec3b04';

final class FacilityEquipmentFamily extends $Family
    with
        $ClassFamilyOverride<
          FacilityEquipment,
          AsyncValue<List<Equipment>>,
          List<Equipment>,
          FutureOr<List<Equipment>>,
          String
        > {
  const FacilityEquipmentFamily._()
    : super(
        retry: null,
        name: r'facilityEquipmentProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FacilityEquipmentProvider call(String facilityId) =>
      FacilityEquipmentProvider._(argument: facilityId, from: this);

  @override
  String toString() => r'facilityEquipmentProvider';
}

abstract class _$FacilityEquipment extends $AsyncNotifier<List<Equipment>> {
  late final _$args = ref.$arg as String;
  String get facilityId => _$args;

  FutureOr<List<Equipment>> build(String facilityId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<List<Equipment>>, List<Equipment>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Equipment>>, List<Equipment>>,
              AsyncValue<List<Equipment>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(facilityDetail)
const facilityDetailProvider = FacilityDetailFamily._();

final class FacilityDetailProvider
    extends
        $FunctionalProvider<AsyncValue<Facility>, Facility, FutureOr<Facility>>
    with $FutureModifier<Facility>, $FutureProvider<Facility> {
  const FacilityDetailProvider._({
    required FacilityDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'facilityDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$facilityDetailHash();

  @override
  String toString() {
    return r'facilityDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Facility> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Facility> create(Ref ref) {
    final argument = this.argument as String;
    return facilityDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FacilityDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$facilityDetailHash() => r'702d1c379c9ad0d7f276b8e49d76be04efa0fe90';

final class FacilityDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Facility>, String> {
  const FacilityDetailFamily._()
    : super(
        retry: null,
        name: r'facilityDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FacilityDetailProvider call(String facilityId) =>
      FacilityDetailProvider._(argument: facilityId, from: this);

  @override
  String toString() => r'facilityDetailProvider';
}

@ProviderFor(facilityServicesList)
const facilityServicesListProvider = FacilityServicesListFamily._();

final class FacilityServicesListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Service>>,
          List<Service>,
          FutureOr<List<Service>>
        >
    with $FutureModifier<List<Service>>, $FutureProvider<List<Service>> {
  const FacilityServicesListProvider._({
    required FacilityServicesListFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'facilityServicesListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$facilityServicesListHash();

  @override
  String toString() {
    return r'facilityServicesListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Service>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Service>> create(Ref ref) {
    final argument = this.argument as String;
    return facilityServicesList(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FacilityServicesListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$facilityServicesListHash() =>
    r'630614b4e072726943a3dfddaca89dd42b73c8b9';

final class FacilityServicesListFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Service>>, String> {
  const FacilityServicesListFamily._()
    : super(
        retry: null,
        name: r'facilityServicesListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FacilityServicesListProvider call(String facilityId) =>
      FacilityServicesListProvider._(argument: facilityId, from: this);

  @override
  String toString() => r'facilityServicesListProvider';
}

@ProviderFor(facilityEquipmentList)
const facilityEquipmentListProvider = FacilityEquipmentListFamily._();

final class FacilityEquipmentListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Equipment>>,
          List<Equipment>,
          FutureOr<List<Equipment>>
        >
    with $FutureModifier<List<Equipment>>, $FutureProvider<List<Equipment>> {
  const FacilityEquipmentListProvider._({
    required FacilityEquipmentListFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'facilityEquipmentListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$facilityEquipmentListHash();

  @override
  String toString() {
    return r'facilityEquipmentListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Equipment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Equipment>> create(Ref ref) {
    final argument = this.argument as String;
    return facilityEquipmentList(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FacilityEquipmentListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$facilityEquipmentListHash() =>
    r'1cda02f2eb074f4bbec3e782e7eb88461df7f733';

final class FacilityEquipmentListFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Equipment>>, String> {
  const FacilityEquipmentListFamily._()
    : super(
        retry: null,
        name: r'facilityEquipmentListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FacilityEquipmentListProvider call(String facilityId) =>
      FacilityEquipmentListProvider._(argument: facilityId, from: this);

  @override
  String toString() => r'facilityEquipmentListProvider';
}
