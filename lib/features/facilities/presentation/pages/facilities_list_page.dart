import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/core/widgets/empty_state_widget.dart';
import 'package:capstone_manager/core/widgets/search_field.dart';
import 'package:capstone_manager/data/models/facility_model.dart';
import 'package:capstone_manager/features/facilities/providers/facility_provider.dart';
import 'package:capstone_manager/features/facilities/presentation/widgets/facility_card.dart';
import 'package:capstone_manager/features/facilities/presentation/widgets/facility_form_dialog.dart';

class FacilitiesListPage extends ConsumerStatefulWidget {
  const FacilitiesListPage({super.key});

  @override
  ConsumerState<FacilitiesListPage> createState() => _FacilitiesListPageState();
}

class _FacilitiesListPageState extends ConsumerState<FacilitiesListPage> {
  final _searchController = TextEditingController();
  List<Facility> _filteredFacilities = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(facilityListProvider.notifier).refresh();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final facilitiesAsync = ref.read(facilityListProvider);
    facilitiesAsync.whenData((facilities) {
      final query = _searchController.text.toLowerCase();
      setState(() {
        _filteredFacilities = facilities.where((facility) {
          return facility.name.toLowerCase().contains(query) ||
              facility.location.toLowerCase().contains(query) ||
              facility.facilityType.toLowerCase().contains(query);
        }).toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final facilitiesAsync = ref.watch(facilityListProvider);

    return AppScaffold(
      title: 'Facilities',
      actions: [
        IconButton(
          icon: const Icon(Icons.filter_list, color: Colors.white),
          onPressed: _showFilterDialog,
        ),
      ],
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showAddFacilityDialog(context),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchField(
              onChanged: (value) => _onSearchChanged(),
              hintText: 'Search facilities...',
            ),
          ),
          Expanded(
            child: facilitiesAsync.when(
              loading: () => const LoadingShimmer(),
              error: (error, stack) => ErrorRetryWidget(
                error: error.toString(),
                onRetry: () =>
                    ref.read(facilityListProvider.notifier).refresh(),
              ),
              data: (facilities) {
                final displayFacilities = _searchController.text.isEmpty
                    ? facilities
                    : _filteredFacilities;

                if (displayFacilities.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.business,
                    title: 'No Facilities',
                    message: _searchController.text.isEmpty
                        ? 'Get started by registering your first facility'
                        : 'No facilities found for "${_searchController.text}"',
                    onAction: _searchController.text.isEmpty
                        ? () => _showAddFacilityDialog(context)
                        : null,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () =>
                      ref.read(facilityListProvider.notifier).refresh(),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: displayFacilities.length,
                    itemBuilder: (context, index) {
                      final facility = displayFacilities[index];
                      return FacilityCard(
                        facility: facility,
                        onTap: () =>
                            context.push('/facilities/${facility.facilityId}'),
                        onEdit: () =>
                            _showEditFacilityDialog(context, facility),
                        onDelete: () => _showDeleteDialog(context, facility),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAddFacilityDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => FacilityFormDialog(
        onSave: (facility) async {
          await ref.read(facilityListProvider.notifier).addFacility(facility);
        },
      ),
    );
  }

  void _showEditFacilityDialog(BuildContext context, Facility facility) {
    showDialog(
      context: context,
      builder: (context) => FacilityFormDialog(
        facility: facility,
        onSave: (updatedFacility) async {
          await ref
              .read(facilityListProvider.notifier)
              .updateFacility(updatedFacility);
        },
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, Facility facility) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Facility'),
        content: Text('Are you sure you want to delete "${facility.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref
                  .read(facilityListProvider.notifier)
                  .deleteFacility(facility.facilityId);
              Navigator.of(context).pop();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Facilities'),
        content: const Text('Filter functionality coming soon...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
