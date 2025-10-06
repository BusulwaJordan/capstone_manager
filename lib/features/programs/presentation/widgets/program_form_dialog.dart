import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/data/models/program_model.dart';
import 'package:capstone_manager/core/widgets/multi_select_chips.dart';

class ProgramFormDialog extends ConsumerStatefulWidget {
  final Program? program;
  final Future<void> Function(Program) onSave;

  const ProgramFormDialog({super.key, this.program, required this.onSave});

  @override
  ConsumerState<ProgramFormDialog> createState() => _ProgramFormDialogState();
}

class _ProgramFormDialogState extends ConsumerState<ProgramFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _alignmentController = TextEditingController();

  final List<String> _selectedFocusAreas = [];
  final List<String> _selectedPhases = [];

  final List<String> _availableFocusAreas = [
    'IoT',
    'Automation',
    'Renewable Energy',
    'AI/ML',
    'Robotics',
    'Data Science',
    'Cybersecurity',
    'Blockchain',
  ];

  final List<String> _availablePhases = [
    'Cross-Skilling',
    'Collaboration',
    'Technical Skills',
    'Prototyping',
    'Commercialization',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.program != null) {
      _nameController.text = widget.program!.name;
      _descriptionController.text = widget.program!.description;
      _alignmentController.text = widget.program!.nationalAlignment;
      _selectedFocusAreas.addAll(widget.program!.focusAreas);
      _selectedPhases.addAll(widget.program!.phases);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _alignmentController.dispose();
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
                widget.program == null ? 'Create Program' : 'Edit Program',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Program Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter program name';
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
                controller: _alignmentController,
                decoration: const InputDecoration(
                  labelText: 'National Alignment',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter national alignment';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Focus Areas',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 8),
              MultiSelectChips(
                options: _availableFocusAreas,
                selectedOptions: _selectedFocusAreas,
                onSelectionChanged: (selected) {
                  setState(() {
                    _selectedFocusAreas.clear();
                    _selectedFocusAreas.addAll(selected);
                  });
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Phases',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 8),
              MultiSelectChips(
                options: _availablePhases,
                selectedOptions: _selectedPhases,
                onSelectionChanged: (selected) {
                  setState(() {
                    _selectedPhases.clear();
                    _selectedPhases.addAll(selected);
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
                      onPressed: _saveProgram,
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

  Future<void> _saveProgram() async {
    if (_formKey.currentState!.validate()) {
      final program = Program(
        programId: widget.program?.programId ?? '',
        name: _nameController.text,
        description: _descriptionController.text,
        nationalAlignment: _alignmentController.text,
        focusAreas: _selectedFocusAreas,
        phases: _selectedPhases,
        createdAt: widget.program?.createdAt,
      );

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
      try {
        await widget.onSave(program);
      } catch (e) {
        if (mounted) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Failed to save program: $e')));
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
