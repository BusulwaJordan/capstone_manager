import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:capstone_manager/data/models/outcome_model.dart';
import 'package:capstone_manager/features/outcomes/providers/outcome_provider.dart';

class OutcomeFormDialog extends ConsumerStatefulWidget {
  final String projectId;
  final Outcome? outcome;
  final Future<void> Function(Outcome) onSave;

  const OutcomeFormDialog({
    super.key,
    required this.projectId,
    this.outcome,
    required this.onSave,
  });

  @override
  ConsumerState<OutcomeFormDialog> createState() => _OutcomeFormDialogState();
}

class _OutcomeFormDialogState extends ConsumerState<OutcomeFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _certificationController = TextEditingController();

  String _selectedType = 'CAD';
  String _selectedStatus = 'Defined';
  PlatformFile? _selectedFile;

  final List<String> _typeOptions = [
    'CAD',
    'PCB',
    'Prototype',
    'Report',
    'Business Plan',
    'Code Repository',
    'Documentation',
  ];

  final List<String> _statusOptions = ['Defined', 'Market Linked', 'Launched'];

  @override
  void initState() {
    super.initState();
    if (widget.outcome != null) {
      _titleController.text = widget.outcome!.title;
      _descriptionController.text = widget.outcome!.description;
      _certificationController.text =
          widget.outcome!.qualityCertification ?? '';
      _selectedType = widget.outcome!.outcomeType;
      _selectedStatus = widget.outcome!.commercializationStatus;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _certificationController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        if (!mounted) return;
        setState(() {
          _selectedFile = result.files.single;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error picking file: $e')));
      }
    }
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
                widget.outcome == null ? 'Add Outcome' : 'Edit Outcome',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Outcome Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter outcome title';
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
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Outcome Type',
                  border: OutlineInputBorder(),
                ),
                items: _typeOptions.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedType = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Commercialization Status',
                  border: OutlineInputBorder(),
                ),
                items: _statusOptions.map((status) {
                  return DropdownMenuItem(value: status, child: Text(status));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStatus = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _certificationController,
                decoration: const InputDecoration(
                  labelText: 'Quality Certification (Optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              // File Upload Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Attach Artifact',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (_selectedFile != null)
                        ListTile(
                          leading: const Icon(Icons.attach_file),
                          title: Text(_selectedFile!.name),
                          subtitle: Text(
                            '${(_selectedFile!.size / 1024 / 1024).toStringAsFixed(2)} MB',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                _selectedFile = null;
                              });
                            },
                          ),
                        )
                      else
                        TextButton.icon(
                          onPressed: _pickFile,
                          icon: const Icon(Icons.upload),
                          label: const Text('Choose File'),
                        ),
                    ],
                  ),
                ),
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
                      onPressed: _saveOutcome,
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

  Future<void> _saveOutcome() async {
    if (!_formKey.currentState!.validate()) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    String? artifactLink;
    // Upload file if selected
    if (_selectedFile != null) {
      try {
        final fileBytes = File(_selectedFile!.path!).readAsBytesSync();
        artifactLink = await ref
            .read(projectOutcomesProvider(widget.projectId).notifier)
            .uploadFile(widget.projectId, _selectedFile!.name, fileBytes);
      } catch (e) {
        if (mounted) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error uploading file: $e')));
        }
        return;
      }
    }

    final outcome = Outcome(
      outcomeId: widget.outcome?.outcomeId ?? '',
      projectId: widget.projectId,
      title: _titleController.text,
      description: _descriptionController.text,
      artifactLink: artifactLink ?? widget.outcome?.artifactLink,
      outcomeType: _selectedType,
      qualityCertification: _certificationController.text.isEmpty
          ? null
          : _certificationController.text,
      commercializationStatus: _selectedStatus,
      createdAt: widget.outcome?.createdAt,
    );

    try {
      await widget.onSave(outcome);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Outcome saved')));
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to save outcome: $e')));
      }
      return;
    }

    if (!mounted) return;
    Navigator.of(context).pop();
    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
