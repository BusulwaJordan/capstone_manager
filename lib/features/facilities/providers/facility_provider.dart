import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:capstone_manager/data/models/facility_model.dart';
import 'package:capstone_manager/data/models/service_model.dart';
import 'package:capstone_manager/data/models/equipment_model.dart';
import 'package:capstone_manager/data/repositories/facility_repository.dart';

part 'facility_provider.g.dart';

@riverpod
class FacilityList extends _$FacilityList {
  @override
  Future<List<Facility>> build() async {
    return _fetchFacilities();
  }

  Future<List<Facility>> _fetchFacilities() async {
    final repository = ref.read(facilityRepositoryProvider);
    return await repository.getAllFacilities();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_fetchFacilities);
  }

  Future<void> addFacility(Facility facility) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.createFacility(facility);
    await refresh();
  }

  Future<void> updateFacility(Facility facility) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.updateFacility(facility);
    await refresh();
  }

  Future<void> deleteFacility(String facilityId) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.deleteFacility(facilityId);
    await refresh();
  }
}

@riverpod
class FacilityServices extends _$FacilityServices {
  @override
  Future<List<Service>> build(String facilityId) async {
    return _fetchServices(facilityId);
  }

  Future<List<Service>> _fetchServices(String facilityId) async {
    final repository = ref.read(facilityRepositoryProvider);
    return await repository.getFacilityServices(facilityId);
  }

  Future<void> addService(Service service) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.createService(service);
    await refresh();
  }

  Future<void> updateService(Service service) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.updateService(service);
    await refresh();
  }

  Future<void> deleteService(String serviceId) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.deleteService(serviceId);
    await refresh();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final facilityId = ref.$arg as String;
    state = await AsyncValue.guard(() => _fetchServices(facilityId));
  }
}

@riverpod
class FacilityEquipment extends _$FacilityEquipment {
  @override
  Future<List<Equipment>> build(String facilityId) async {
    return _fetchEquipment(facilityId);
  }

  Future<List<Equipment>> _fetchEquipment(String facilityId) async {
    final repository = ref.read(facilityRepositoryProvider);
    return await repository.getFacilityEquipment(facilityId);
  }

  Future<void> addEquipment(Equipment equipment) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.createEquipment(equipment);
    await refresh();
  }

  Future<void> updateEquipment(Equipment equipment) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.updateEquipment(equipment);
    await refresh();
  }

  Future<void> deleteEquipment(String equipmentId) async {
    final repository = ref.read(facilityRepositoryProvider);
    await repository.deleteEquipment(equipmentId);
    await refresh();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final facilityId = ref.$arg as String;
    state = await AsyncValue.guard(() => _fetchEquipment(facilityId));
  }
}

@riverpod
Future<Facility> facilityDetail(Ref ref, String facilityId) async {
  final repository = ref.read(facilityRepositoryProvider);
  return await repository.getFacilityById(facilityId);
}

@riverpod
Future<List<Service>> facilityServicesList(Ref ref, String facilityId) async {
  final repository = ref.read(facilityRepositoryProvider);
  return await repository.getFacilityServices(facilityId);
}

@riverpod
Future<List<Equipment>> facilityEquipmentList(
  Ref ref,
  String facilityId,
) async {
  final repository = ref.read(facilityRepositoryProvider);
  return await repository.getFacilityEquipment(facilityId);
}

// facilityProjects is provided by the projects feature (project_provider.dart)
