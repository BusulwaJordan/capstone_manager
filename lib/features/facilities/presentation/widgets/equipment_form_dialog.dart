import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/data/models/equipment_model.dart';

class EquipmentFormDialog extends ConsumerStatefulWidget {
  final Equipment? equipment;
  final Future<void> Function(Equipment) onSave;

  const EquipmentFormDialog({super.key, this.equipment, required this.onSave});

  @override
  ConsumerState<EquipmentFormDialog> createState() =>
      _EquipmentFormDialogState();
}

class _EquipmentFormDialogState extends ConsumerState<EquipmentFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _capabilitiesController = TextEditingController();
  final _inventoryController = TextEditingController();
  String _usageDomain = 'Research';
  String _supportPhase = 'Testing';

  final List<String> _usageOptions = ['Research', 'Production', 'Education'];
  final List<String> _supportOptions = ['Testing', 'Maintenance', 'Deployment'];

  @override
  void initState() {
    super.initState();
    if (widget.equipment != null) {
      _nameController.text = widget.equipment!.name;
      _descriptionController.text = widget.equipment!.description;
      _capabilitiesController.text = widget.equipment!.capabilities;
      _inventoryController.text = widget.equipment!.inventoryCode;
      _usageDomain = widget.equipment!.usageDomain;
      _supportPhase = widget.equipment!.supportPhase;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _capabilitiesController.dispose();
    _inventoryController.dispose();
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
                widget.equipment == null ? 'Add Equipment' : 'Edit Equipment',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Enter name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter description' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _capabilitiesController,
                decoration: const InputDecoration(
                  labelText: 'Capabilities (comma separated)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _inventoryController,
                decoration: const InputDecoration(
                  labelText: 'Inventory Code',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _usageDomain,
                items: _usageOptions
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) =>
                    setState(() => _usageDomain = v ?? _usageDomain),
                decoration: const InputDecoration(
                  labelText: 'Usage Domain',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _supportPhase,
                items: _supportOptions
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) =>
                    setState(() => _supportPhase = v ?? _supportPhase),
                decoration: const InputDecoration(
                  labelText: 'Support Phase',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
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
                      onPressed: _save,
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

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final equipment = Equipment(
      equipmentId: widget.equipment?.equipmentId ?? '',
      facilityId: widget.equipment?.facilityId ?? '',
      name: _nameController.text,
      capabilities: _capabilitiesController.text,
      description: _descriptionController.text,
      inventoryCode: _inventoryController.text,
      usageDomain: _usageDomain,
      supportPhase: _supportPhase,
    );

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
    try {
      await widget.onSave(equipment);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Equipment saved')));
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to add equipment: $e')));
      }
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pop();
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
