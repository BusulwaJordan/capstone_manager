import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/data/models/project_model.dart';
import 'package:capstone_manager/features/programs/providers/program_provider.dart';
import 'package:capstone_manager/features/facilities/providers/facility_provider.dart';

class ProjectFormDialog extends ConsumerStatefulWidget {
  final Project? project;
  final Future<void> Function(Project) onSave;

  const ProjectFormDialog({super.key, this.project, required this.onSave});

  @override
  ConsumerState<ProjectFormDialog> createState() => _ProjectFormDialogState();
}

class _ProjectFormDialogState extends ConsumerState<ProjectFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _testingController = TextEditingController();
  final _commercializationController = TextEditingController();

  String? _selectedProgramId;
  String? _selectedFacilityId;
  String _selectedNature = 'Research';
  String _selectedInnovation = 'IoT devices';
  String _selectedStage = 'Concept';

  final List<String> _natureOptions = [
    'Research',
    'Prototype',
    'Applied Work',
    'Development',
  ];

  final List<String> _innovationOptions = [
    'IoT devices',
    'Smart home',
    'Renewable energy',
    'Automation',
    'AI/ML solutions',
    'Robotics',
  ];

  final List<String> _stageOptions = [
    'Concept',
    'Prototype',
    'MVP',
    'Market Launch',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.project != null) {
      _titleController.text = widget.project!.title;
      _descriptionController.text = widget.project!.description;
      _testingController.text = widget.project!.testingRequirements;
      _commercializationController.text = widget.project!.commercializationPlan;
      _selectedProgramId = widget.project!.programId;
      _selectedFacilityId = widget.project!.facilityId;
      _selectedNature = widget.project!.natureOfProject;
      _selectedInnovation = widget.project!.innovationFocus;
      _selectedStage = widget.project!.prototypeStage;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _testingController.dispose();
    _commercializationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final programsAsync = ref.watch(programListProvider);
    final facilitiesAsync = ref.watch(facilityListProvider);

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
                widget.project == null ? 'Create Project' : 'Edit Project',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Project Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter project title';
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
              programsAsync.when(
                loading: () => const CircularProgressIndicator(),
                error: (error, stack) => Text('Error loading programs: $error'),
                data: (programs) {
                  return DropdownButtonFormField<String>(
                    initialValue: _selectedProgramId,
                    decoration: const InputDecoration(
                      labelText: 'Program',
                      border: OutlineInputBorder(),
                    ),
                    items: programs.map((program) {
                      return DropdownMenuItem(
                        value: program.programId,
                        child: Text(program.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedProgramId = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a program';
                      }
                      return null;
                    },
                  );
                },
              ),
              const SizedBox(height: 16),
              facilitiesAsync.when(
                loading: () => const CircularProgressIndicator(),
                error: (error, stack) =>
                    Text('Error loading facilities: $error'),
                data: (facilities) {
                  return DropdownButtonFormField<String>(
                    initialValue: _selectedFacilityId,
                    decoration: const InputDecoration(
                      labelText: 'Facility',
                      border: OutlineInputBorder(),
                    ),
                    items: facilities.map((facility) {
                      return DropdownMenuItem(
                        value: facility.facilityId,
                        child: Text(facility.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedFacilityId = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a facility';
                      }
                      return null;
                    },
                  );
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedNature,
                decoration: const InputDecoration(
                  labelText: 'Nature of Project',
                  border: OutlineInputBorder(),
                ),
                items: _natureOptions.map((nature) {
                  return DropdownMenuItem(value: nature, child: Text(nature));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedNature = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedInnovation,
                decoration: const InputDecoration(
                  labelText: 'Innovation Focus',
                  border: OutlineInputBorder(),
                ),
                items: _innovationOptions.map((innovation) {
                  return DropdownMenuItem(
                    value: innovation,
                    child: Text(innovation),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedInnovation = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedStage,
                decoration: const InputDecoration(
                  labelText: 'Prototype Stage',
                  border: OutlineInputBorder(),
                ),
                items: _stageOptions.map((stage) {
                  return DropdownMenuItem(value: stage, child: Text(stage));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStage = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _testingController,
                decoration: const InputDecoration(
                  labelText: 'Testing Requirements',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter testing requirements';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _commercializationController,
                decoration: const InputDecoration(
                  labelText: 'Commercialization Plan',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter commercialization plan';
                  }
                  return null;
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
                      onPressed: _saveProject,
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

  Future<void> _saveProject() async {
    if (_formKey.currentState!.validate() &&
        _selectedProgramId != null &&
        _selectedFacilityId != null) {
      final project = Project(
        projectId: widget.project?.projectId ?? '',
        programId: _selectedProgramId!,
        facilityId: _selectedFacilityId!,
        title: _titleController.text,
        natureOfProject: _selectedNature,
        description: _descriptionController.text,
        innovationFocus: _selectedInnovation,
        prototypeStage: _selectedStage,
        testingRequirements: _testingController.text,
        commercializationPlan: _commercializationController.text,
        startDate: widget.project?.startDate,
        endDate: widget.project?.endDate,
        createdAt: widget.project?.createdAt,
      );

      // call onSave and await completion, with basic error handling
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
      try {
        await widget.onSave(project);
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Project saved')));
        }
      } catch (e) {
        if (mounted) {
          Navigator.of(context).pop(); // remove progress
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Failed to save project: $e')));
        }
        return;
      }
      if (!mounted) return;
      Navigator.of(context).pop(); // remove progress
      if (!mounted) return;
      Navigator.of(context).pop();
    }
  }
}
