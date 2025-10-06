import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/data/models/facility_model.dart';
import 'package:capstone_manager/core/widgets/multi_select_chips.dart';

class FacilityFormDialog extends ConsumerStatefulWidget {
  final Facility? facility;
  final Future<void> Function(Facility) onSave;

  const FacilityFormDialog({super.key, this.facility, required this.onSave});

  @override
  ConsumerState<FacilityFormDialog> createState() => _FacilityFormDialogState();
}

class _FacilityFormDialogState extends ConsumerState<FacilityFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _partnerController = TextEditingController();

  String _selectedFacilityType = 'Lab';
  final List<String> _selectedCapabilities = [];

  final List<String> _facilityTypes = [
    'Lab',
    'Workshop',
    'Testing Center',
    'Maker Space',
    'Research Center',
  ];

  final List<String> _capabilityOptions = [
    'CNC Machining',
    'PCB Fabrication',
    '3D Printing',
    'Welding',
    'Materials Testing',
    'Electronics Testing',
    'Software Development',
    'Prototyping',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.facility != null) {
      _nameController.text = widget.facility!.name;
      _locationController.text = widget.facility!.location;
      _descriptionController.text = widget.facility!.description;
      _partnerController.text = widget.facility!.partnerOrganization;
      _selectedFacilityType = widget.facility!.facilityType;
      _selectedCapabilities.addAll(widget.facility!.capabilities);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _partnerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.facility == null ? 'Register Facility' : 'Edit Facility',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Facility Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter facility name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _partnerController,
                decoration: const InputDecoration(
                  labelText: 'Partner Organization',
                  border: OutlineInputBorder(),
                  hintText: 'e.g., UniPod, UIRI, Lwera',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter partner organization';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedFacilityType,
                decoration: const InputDecoration(
                  labelText: 'Facility Type',
                  border: OutlineInputBorder(),
                ),
                items: _facilityTypes.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedFacilityType = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Capabilities',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 8),
              MultiSelectChips(
                options: _capabilityOptions,
                selectedOptions: _selectedCapabilities,
                onSelectionChanged: (selected) {
                  setState(() {
                    _selectedCapabilities.clear();
                    _selectedCapabilities.addAll(selected);
                  });
                },
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveFacility,
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveFacility() async {
    if (_formKey.currentState!.validate()) {
      final facility = Facility(
        facilityId: widget.facility?.facilityId ?? '',
        name: _nameController.text,
        location: _locationController.text,
        description: _descriptionController.text,
        partnerOrganization: _partnerController.text,
        facilityType: _selectedFacilityType,
        capabilities: _selectedCapabilities,
        createdAt: widget.facility?.createdAt,
      );

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
      try {
        await widget.onSave(facility);
      } catch (e) {
        if (mounted) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to save facility: $e')),
          );
        }
        return;
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      if (!mounted) return;
      Navigator.of(context).pop();
    }
  }
}
