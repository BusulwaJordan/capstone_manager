import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/data/models/facility_model.dart';
import 'package:capstone_manager/data/models/service_model.dart';
import 'package:capstone_manager/data/models/equipment_model.dart';
import 'package:capstone_manager/features/facilities/presentation/widgets/service_form_dialog.dart';
import 'package:capstone_manager/features/facilities/presentation/widgets/equipment_form_dialog.dart';
import 'package:capstone_manager/features/facilities/providers/facility_provider.dart';
import 'package:capstone_manager/features/projects/providers/project_provider.dart'
    as projects_prov;
import 'package:capstone_manager/data/models/project_model.dart';

class FacilityDetailPage extends ConsumerWidget {
  final String facilityId;

  const FacilityDetailPage({super.key, required this.facilityId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final facilityAsync = ref.watch(facilityDetailProvider(facilityId));
    final servicesAsync = ref.watch(facilityServicesProvider(facilityId));
    final equipmentAsync = ref.watch(facilityEquipmentProvider(facilityId));
    final projectsAsync = ref.watch(
      projects_prov.facilityProjectsListProvider(facilityId),
    );

    return facilityAsync.when(
      loading: () =>
          AppScaffold(title: 'Facility Details', body: const LoadingShimmer()),
      error: (error, stack) => AppScaffold(
        title: 'Facility Details',
        body: ErrorRetryWidget(
          error: error.toString(),
          onRetry: () => ref.refresh(facilityDetailProvider(facilityId)),
        ),
      ),
      data: (facility) {
        return AppScaffold(
          title: facility.name,
          body: DefaultTabController(
            length: 4,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  child: TabBar(
                    labelColor: Colors.blue,
                    unselectedLabelColor: Colors.grey,
                    tabs: const [
                      Tab(text: 'Overview'),
                      Tab(text: 'Services'),
                      Tab(text: 'Equipment'),
                      Tab(text: 'Projects'),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildOverviewTab(facility),
                      _buildServicesTab(
                        context,
                        servicesAsync,
                        ref,
                        facilityId,
                      ),
                      _buildEquipmentTab(
                        context,
                        equipmentAsync,
                        ref,
                        facilityId,
                      ),
                      _buildProjectsTab(projectsAsync, ref, facilityId),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOverviewTab(Facility facility) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    facility.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailItem('Location', facility.location),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                    'Partner Organization',
                    facility.partnerOrganization,
                  ),
                  const SizedBox(height: 8),
                  _buildDetailItem('Facility Type', facility.facilityType),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                    'Capabilities',
                    facility.capabilities.join(', '),
                  ),
                  const SizedBox(height: 8),
                  if (facility.createdAt != null)
                    _buildDetailItem(
                      'Created',
                      _formatDate(facility.createdAt!),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesTab(
    BuildContext context,
    AsyncValue<List<Service>> servicesAsync,
    WidgetRef ref,
    String facilityId,
  ) {
    return servicesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorRetryWidget(
        error: error.toString(),
        onRetry: () =>
            ref.read(facilityServicesProvider(facilityId).notifier).refresh(),
      ),
      data: (services) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => ServiceFormDialog(
                          onSave: (service) async {
                            // ensure facility id is set
                            final s = service.copyWith(facilityId: facilityId);
                            await ref
                                .read(
                                  facilityServicesProvider(facilityId).notifier,
                                )
                                .addService(s);
                          },
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Service'),
                  ),
                ],
              ),
            ),
            if (services.isEmpty)
              const Expanded(
                child: Center(
                  child: Text('No services available for this facility'),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    final service = services[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const Icon(Icons.build, color: Colors.blue),
                        title: Text(service.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(service.description),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              children: [
                                Chip(
                                  label: Text(service.category),
                                  visualDensity: VisualDensity.compact,
                                ),
                                Chip(
                                  label: Text(service.skillType),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => ServiceFormDialog(
                                    service: service,
                                    onSave: (updated) async {
                                      final s = updated.copyWith(
                                        facilityId: facilityId,
                                      );
                                      await ref
                                          .read(
                                            facilityServicesProvider(
                                              facilityId,
                                            ).notifier,
                                          )
                                          .updateService(s);
                                    },
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                final confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (c) => AlertDialog(
                                    title: const Text('Delete Service'),
                                    content: const Text(
                                      'Are you sure you want to delete this service?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(c).pop(false),
                                        child: const Text('Cancel'),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(c).pop(true),
                                        child: const Text('Delete'),
                                      ),
                                    ],
                                  ),
                                );
                                if (confirm == true) {
                                  await ref
                                      .read(
                                        facilityServicesProvider(
                                          facilityId,
                                        ).notifier,
                                      )
                                      .deleteService(service.serviceId);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildEquipmentTab(
    BuildContext context,
    AsyncValue<List<Equipment>> equipmentAsync,
    WidgetRef ref,
    String facilityId,
  ) {
    return equipmentAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorRetryWidget(
        error: error.toString(),
        onRetry: () =>
            ref.read(facilityEquipmentProvider(facilityId).notifier).refresh(),
      ),
      data: (equipment) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => EquipmentFormDialog(
                          onSave: (equipment) async {
                            final e = equipment.copyWith(
                              facilityId: facilityId,
                            );
                            await ref
                                .read(
                                  facilityEquipmentProvider(
                                    facilityId,
                                  ).notifier,
                                )
                                .addEquipment(e);
                          },
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Equipment'),
                  ),
                ],
              ),
            ),
            if (equipment.isEmpty)
              const Expanded(
                child: Center(
                  child: Text('No equipment available for this facility'),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: equipment.length,
                  itemBuilder: (context, index) {
                    final item = equipment[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const Icon(
                          Icons.computer,
                          color: Colors.green,
                        ),
                        title: Text(item.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.description),
                            const SizedBox(height: 4),
                            Text('Capabilities: ${item.capabilities}'),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 8,
                              children: [
                                Chip(
                                  label: Text(item.usageDomain),
                                  visualDensity: VisualDensity.compact,
                                ),
                                Chip(
                                  label: Text(item.supportPhase),
                                  visualDensity: VisualDensity.compact,
                                ),
                                Chip(
                                  label: Text('Code: ${item.inventoryCode}'),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => EquipmentFormDialog(
                                    equipment: item,
                                    onSave: (updated) async {
                                      final e = updated.copyWith(
                                        facilityId: facilityId,
                                      );
                                      await ref
                                          .read(
                                            facilityEquipmentProvider(
                                              facilityId,
                                            ).notifier,
                                          )
                                          .updateEquipment(e);
                                    },
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                final confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (c) => AlertDialog(
                                    title: const Text('Delete Equipment'),
                                    content: const Text(
                                      'Are you sure you want to delete this equipment?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(c).pop(false),
                                        child: const Text('Cancel'),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(c).pop(true),
                                        child: const Text('Delete'),
                                      ),
                                    ],
                                  ),
                                );
                                if (confirm == true) {
                                  await ref
                                      .read(
                                        facilityEquipmentProvider(
                                          facilityId,
                                        ).notifier,
                                      )
                                      .deleteEquipment(item.equipmentId);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildProjectsTab(
    AsyncValue<List<Project>> projectsAsync,
    WidgetRef ref,
    String facilityId,
  ) {
    return projectsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorRetryWidget(
        error: error.toString(),
        onRetry: () =>
            ref.refresh(projects_prov.facilityProjectsListProvider(facilityId)),
      ),
      data: (projectsList) {
        final projects = projectsList;
        if (projects.isEmpty) {
          return const Center(
            child: Text('No projects associated with this facility'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: projects.length,
          itemBuilder: (context, index) {
            final project = projects[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.work, color: Colors.orange),
                title: Text(project.title),
                subtitle: Text(project.description),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Navigate to project detail
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 16)),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
