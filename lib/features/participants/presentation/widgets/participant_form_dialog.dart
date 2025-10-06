import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/data/models/participant_model.dart';

class ParticipantFormDialog extends ConsumerStatefulWidget {
  final Participant? participant;
  final Future<void> Function(Participant) onSave;

  const ParticipantFormDialog({
    super.key,
    this.participant,
    required this.onSave,
  });

  @override
  ConsumerState<ParticipantFormDialog> createState() =>
      _ParticipantFormDialogState();
}

class _ParticipantFormDialogState extends ConsumerState<ParticipantFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String _selectedAffiliation = 'CS';
  String _selectedSpecialization = 'Software';
  String _selectedInstitution = 'SCIT';
  bool _crossSkillTrained = false;

  final List<String> _affiliationOptions = ['CS', 'SE', 'Engineering', 'Other'];

  final List<String> _specializationOptions = [
    'Software',
    'Hardware',
    'Business',
    'Design',
    'Research',
  ];

  final List<String> _institutionOptions = [
    'SCIT',
    'CEDAT',
    'UniPod',
    'UIRI',
    'Lwera',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.participant != null) {
      _nameController.text = widget.participant!.fullName;
      _emailController.text = widget.participant!.email;
      _selectedAffiliation = widget.participant!.affiliation;
      _selectedSpecialization = widget.participant!.specialization;
      _selectedInstitution = widget.participant!.institution;
      _crossSkillTrained = widget.participant!.crossSkillTrained;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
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
                widget.participant == null
                    ? 'Add Participant'
                    : 'Edit Participant',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter full name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedAffiliation,
                decoration: const InputDecoration(
                  labelText: 'Affiliation',
                  border: OutlineInputBorder(),
                ),
                items: _affiliationOptions.map((affiliation) {
                  return DropdownMenuItem(
                    value: affiliation,
                    child: Text(affiliation),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedAffiliation = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedSpecialization,
                decoration: const InputDecoration(
                  labelText: 'Specialization',
                  border: OutlineInputBorder(),
                ),
                items: _specializationOptions.map((specialization) {
                  return DropdownMenuItem(
                    value: specialization,
                    child: Text(specialization),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedSpecialization = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedInstitution,
                decoration: const InputDecoration(
                  labelText: 'Institution',
                  border: OutlineInputBorder(),
                ),
                items: _institutionOptions.map((institution) {
                  return DropdownMenuItem(
                    value: institution,
                    child: Text(institution),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedInstitution = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('Cross-Skill Trained'),
                value: _crossSkillTrained,
                onChanged: (value) {
                  setState(() {
                    _crossSkillTrained = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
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
                      onPressed: _saveParticipant,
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

  Future<void> _saveParticipant() async {
    if (_formKey.currentState!.validate()) {
      final participant = Participant(
        participantId: widget.participant?.participantId ?? '',
        fullName: _nameController.text,
        email: _emailController.text,
        affiliation: _selectedAffiliation,
        specialization: _selectedSpecialization,
        crossSkillTrained: _crossSkillTrained,
        institution: _selectedInstitution,
        createdAt: widget.participant?.createdAt,
      );

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
      try {
        await widget.onSave(participant);
      } catch (e) {
        if (mounted) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to save participant: $e')),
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
