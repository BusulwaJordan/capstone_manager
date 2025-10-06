import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../datasources/supabase_client.dart';
import '../models/facility_model.dart';
import '../models/service_model.dart';
import '../models/equipment_model.dart';

part 'facility_repository.g.dart';

@riverpod
FacilityRepository facilityRepository(Ref ref) {
  return FacilityRepository();
}

class FacilityRepository {
  final _client = SupabaseClient.instance.client;

  Future<List<Facility>> getAllFacilities() async {
    final response = await _client
        .from('facilities')
        .select()
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => Facility.fromJson(_normalizeFacilityJson(json)))
        .toList();
  }

  Future<Facility> getFacilityById(String facilityId) async {
    final response = await _client
        .from('facilities')
        .select()
        .eq('facility_id', facilityId)
        .single();
    return Facility.fromJson(_normalizeFacilityJson(response));
  }

  Future<Facility> createFacility(Facility facility) async {
    final payload = {
      'name': facility.name,
      'location': facility.location,
      'description': facility.description,
      'partner_organization': facility.partnerOrganization,
      'facility_type': facility.facilityType,
      'capabilities': facility.capabilities,
    };

    final response = await _client
        .from('facilities')
        .insert(payload)
        .select()
        .single();

    return Facility.fromJson(_normalizeFacilityJson(response));
  }

  Future<Facility> updateFacility(Facility facility) async {
    final payload = {
      'name': facility.name,
      'location': facility.location,
      'description': facility.description,
      'partner_organization': facility.partnerOrganization,
      'facility_type': facility.facilityType,
      'capabilities': facility.capabilities,
    };

    final response = await _client
        .from('facilities')
        .update(payload)
        .eq('facility_id', facility.facilityId)
        .select()
        .single();

    return Facility.fromJson(_normalizeFacilityJson(response));
  }

  Future<void> deleteFacility(String facilityId) async {
    await _client.from('facilities').delete().eq('facility_id', facilityId);
  }

  // Services
  Future<List<Service>> getFacilityServices(String facilityId) async {
    final response = await _client
        .from('services')
        .select()
        .eq('facility_id', facilityId)
        .order('created_at', ascending: false);
    return (response as List)
        .map((json) => Service.fromJson(_normalizeServiceJson(json)))
        .toList();
  }

  Future<Service> createService(Service service) async {
    final response = await _client
        .from('services')
        .insert({
          'name': service.name,
          'description': service.description,
          'facility_id': service.facilityId,
          'category': service.category,
          'skill_type': service.skillType,
        })
        .select()
        .single();
    return Service.fromJson(_normalizeServiceJson(response));
  }

  Future<Service> updateService(Service service) async {
    final payload = {
      'name': service.name,
      'description': service.description,
      'category': service.category,
      'skill_type': service.skillType,
    };

    final response = await _client
        .from('services')
        .update(payload)
        .eq('service_id', service.serviceId)
        .select()
        .single();

    return Service.fromJson(_normalizeServiceJson(response));
  }

  Future<void> deleteService(String serviceId) async {
    await _client.from('services').delete().eq('service_id', serviceId);
  }

  // Equipment
  Future<List<Equipment>> getFacilityEquipment(String facilityId) async {
    final response = await _client
        .from('equipment')
        .select()
        .eq('facility_id', facilityId)
        .order('created_at', ascending: false);
    return (response as List)
        .map((json) => Equipment.fromJson(_normalizeEquipmentJson(json)))
        .toList();
  }

  Future<Equipment> createEquipment(Equipment equipment) async {
    final response = await _client
        .from('equipment')
        .insert({
          'name': equipment.name,
          'description': equipment.description,
          'facility_id': equipment.facilityId,
          'capabilities': equipment.capabilities,
          'inventory_code': equipment.inventoryCode,
          'usage_domain': equipment.usageDomain,
          'support_phase': equipment.supportPhase,
        })
        .select()
        .single();
    return Equipment.fromJson(_normalizeEquipmentJson(response));
  }

  Future<Equipment> updateEquipment(Equipment equipment) async {
    final payload = {
      'name': equipment.name,
      'description': equipment.description,
      'capabilities': equipment.capabilities,
      'inventory_code': equipment.inventoryCode,
      'usage_domain': equipment.usageDomain,
      'support_phase': equipment.supportPhase,
    };

    final response = await _client
        .from('equipment')
        .update(payload)
        .eq('equipment_id', equipment.equipmentId)
        .select()
        .single();

    return Equipment.fromJson(_normalizeEquipmentJson(response));
  }

  Future<void> deleteEquipment(String equipmentId) async {
    await _client.from('equipment').delete().eq('equipment_id', equipmentId);
  }

  Map<String, dynamic> _normalizeServiceJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);
    final m = Map<String, dynamic>.from(json);

    return {
      'serviceId': (m['service_id'] ?? m['serviceId'] ?? '').toString(),
      'facilityId': (m['facility_id'] ?? m['facilityId'] ?? '').toString(),
      'name': (m['name'] ?? '').toString(),
      'description': (m['description'] ?? '').toString(),
      'category': (m['category'] ?? '').toString(),
      'skillType': (m['skill_type'] ?? m['skillType'] ?? '').toString(),
      'createdAt': (m['created_at'] ?? m['createdAt'])?.toString(),
    };
  }

  Map<String, dynamic> _normalizeEquipmentJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);
    final m = Map<String, dynamic>.from(json);

    return {
      'equipmentId': (m['equipment_id'] ?? m['equipmentId'] ?? '').toString(),
      'facilityId': (m['facility_id'] ?? m['facilityId'] ?? '').toString(),
      'name': (m['name'] ?? '').toString(),
      'capabilities': (m['capabilities'] ?? '').toString(),
      'description': (m['description'] ?? '').toString(),
      'inventoryCode': (m['inventory_code'] ?? m['inventoryCode'] ?? '')
          .toString(),
      'usageDomain': (m['usage_domain'] ?? m['usageDomain'] ?? '').toString(),
      'supportPhase': (m['support_phase'] ?? m['supportPhase'] ?? '')
          .toString(),
      'createdAt': (m['created_at'] ?? m['createdAt'])?.toString(),
    };
  }

  Map<String, dynamic> _normalizeFacilityJson(dynamic json) {
    if (json is! Map<String, dynamic>) return Map<String, dynamic>.from(json);
    final m = Map<String, dynamic>.from(json);

    final facilityId = (m['facility_id'] ?? m['facilityId'] ?? '').toString();
    final name = (m['name'] ?? '').toString();
    final location = (m['location'] ?? '').toString();
    final description = (m['description'] ?? '').toString();
    final partnerOrganization =
        (m['partner_organization'] ?? m['partnerOrganization'] ?? '')
            .toString();
    final facilityType = (m['facility_type'] ?? m['facilityType'] ?? '')
        .toString();

    List<String> capabilities = [];
    final caps = m['capabilities'] ?? m['capabilities'];
    if (caps is List) {
      capabilities = caps
          .map((e) => e?.toString() ?? '')
          .where((s) => s.isNotEmpty)
          .toList();
    }

    return {
      'facilityId': facilityId,
      'name': name,
      'location': location,
      'description': description,
      'partnerOrganization': partnerOrganization,
      'facilityType': facilityType,
      'capabilities': capabilities,
      'createdAt': (m['created_at'] ?? m['createdAt'])?.toString(),
      'updatedAt': (m['updated_at'] ?? m['updatedAt'])?.toString(),
    };
  }
}
