import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/data/models/project_model.dart';
import 'package:capstone_manager/data/models/project_participant_model.dart';
import 'package:capstone_manager/data/models/participant_model.dart';
import 'package:capstone_manager/features/participants/providers/participant_provider.dart';
import 'package:capstone_manager/features/projects/providers/project_provider.dart';
import 'package:capstone_manager/data/repositories/project_repository.dart';

/// Participant detail page — shows profile, recent projects, assignments,
/// and provides Assign / Edit actions.
class ParticipantDetailPage extends ConsumerWidget {
  final String participantId;
  const ParticipantDetailPage({Key? key, required this.participantId})
    : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final participantAsync = ref.watch(
      participantDetailProvider(participantId),
    );
    final projectsAsync = ref.watch(projectListProvider);
    final assignedAsync = ref.watch(participantProjectsProvider(participantId));

    return participantAsync.when(
      loading: () =>
          AppScaffold(title: 'Participant', body: const LoadingShimmer()),
      error: (e, s) => AppScaffold(
        title: 'Participant',
        body: ErrorRetryWidget(
          error: e.toString(),
          onRetry: () =>
              ref.invalidate(participantDetailProvider(participantId)),
        ),
      ),
      data: (participant) => AppScaffold(
        title: participant.fullName,
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 26,
                  child: Text(
                    participant.fullName.isNotEmpty
                        ? participant.fullName[0]
                        : '?',
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    participant.fullName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                projectsAsync.maybeWhen(
                  data: (projects) => ElevatedButton.icon(
                    onPressed: () =>
                        _openAssignDialog(context, ref, projects, participant),
                    icon: const Icon(Icons.person_add),
                    label: const Text('Assign'),
                  ),
                  orElse: () => ElevatedButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Projects not ready')),
                    ),
                    icon: const Icon(Icons.person_add),
                    label: const Text('Assign'),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => _openEditDialog(context, ref, participant),
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(participant.email),
            ),
            ListTile(
              leading: const Icon(Icons.business),
              title: const Text('Affiliation'),
              subtitle: Text(
                participant.affiliation.isNotEmpty
                    ? participant.affiliation
                    : '—',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.account_balance),
              title: const Text('Institution'),
              subtitle: Text(
                participant.institution.isNotEmpty
                    ? participant.institution
                    : '—',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.star_border),
              title: const Text('Specialization'),
              subtitle: Text(
                participant.specialization.isNotEmpty
                    ? participant.specialization
                    : '—',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.swap_horiz),
              title: const Text('Cross-skilled trained'),
              subtitle: Text(participant.crossSkillTrained ? 'Yes' : 'No'),
            ),
            if (participant.createdAt != null)
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text('Created At'),
                subtitle: Text(
                  DateFormat.yMMMd().add_jm().format(
                    participant.createdAt!.toLocal(),
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // Recent projects — horizontal list to avoid overlap
            projectsAsync.maybeWhen(
              data: (projects) {
                final recent =
                    projects.where((p) => p.createdAt != null).toList()
                      ..sort((a, b) => b.createdAt!.compareTo(a.createdAt!));
                final list = recent.take(5).toList();
                if (list.isEmpty) return const SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        'Recent projects',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 120,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: list.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (c, i) {
                          final pr = list[i];
                          return SizedBox(
                            width: 260,
                            child: Card(
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      pr.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      pr.innovationFocus,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const Spacer(),
                                    if (pr.createdAt != null)
                                      Text(
                                        DateFormat.yMMMd().format(
                                          pr.createdAt!,
                                        ),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                );
              },
              orElse: () => const SizedBox.shrink(),
            ),

            const SizedBox(height: 16),

            // Assigned projects
            assignedAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, s) =>
                  Center(child: Text('Failed to load assigned projects: $e')),
              data: (assigned) {
                if (assigned.isEmpty)
                  return const Center(child: Text('No assigned projects'));
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: assigned.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) {
                    final p = assigned[i];
                    return Card(
                      elevation: 2,
                      child: ListTile(
                        title: Text(p.title),
                        subtitle: Text(p.innovationFocus),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.remove_circle,
                            color: Colors.red,
                          ),
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (c) => AlertDialog(
                                title: const Text('Unassign'),
                                content: Text(
                                  'Remove ${participant.fullName} from "${p.title}"?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(c).pop(false),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.of(c).pop(true),
                                    child: const Text(
                                      'Remove',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              try {
                                await ref
                                    .read(projectRepositoryProvider)
                                    .removeParticipantFromProject(
                                      p.projectId,
                                      participantId,
                                    );
                                if (!Navigator.of(context).mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Removed')),
                                );
                                ref.invalidate(
                                  participantProjectsProvider(participantId),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Failed: $e')),
                                );
                              }
                            }
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openAssignDialog(
    BuildContext context,
    WidgetRef ref,
    List<Project> projects,
    Participant participant,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        String? selectedId = projects.isNotEmpty
            ? projects.first.projectId
            : null;
        final roleCtl = TextEditingController();
        final skillCtl = TextEditingController();
        return AlertDialog(
          title: const Text('Assign to project'),
          content: StatefulBuilder(
            builder: (sctx, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButton<String>(
                    value: selectedId,
                    items: projects
                        .map(
                          (p) => DropdownMenuItem(
                            value: p.projectId,
                            child: Text(p.title),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => selectedId = v),
                  ),
                  TextField(
                    controller: roleCtl,
                    decoration: const InputDecoration(labelText: 'Role'),
                  ),
                  TextField(
                    controller: skillCtl,
                    decoration: const InputDecoration(
                      labelText: 'Skill (optional)',
                    ),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(ctx).pop();
                if (selectedId == null) return;
                final assignment = ProjectParticipant(
                  projectId: selectedId!,
                  participantId: participant.participantId,
                  roleOnProject: roleCtl.text.trim(),
                  skillRole: skillCtl.text.trim(),
                );
                try {
                  await ref
                      .read(projectRepositoryProvider)
                      .assignParticipantToProject(assignment);
                  if (!Navigator.of(context).mounted) return;
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Assigned')));
                  ref.invalidate(participantProjectsProvider(participantId));
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Failed: $e')));
                }
              },
              child: const Text('Assign'),
            ),
          ],
        );
      },
    );
  }

  void _openEditDialog(
    BuildContext context,
    WidgetRef ref,
    Participant participant,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final nameCtl = TextEditingController(text: participant.fullName);
        final emailCtl = TextEditingController(text: participant.email);
        final affiliationCtl = TextEditingController(
          text: participant.affiliation,
        );
        final institutionCtl = TextEditingController(
          text: participant.institution,
        );
        final specializationCtl = TextEditingController(
          text: participant.specialization,
        );
        bool cross = participant.crossSkillTrained;
        return AlertDialog(
          title: const Text('Edit participant'),
          content: StatefulBuilder(
            builder: (sctx, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameCtl,
                      decoration: const InputDecoration(labelText: 'Full name'),
                    ),
                    TextField(
                      controller: emailCtl,
                      decoration: const InputDecoration(labelText: 'Email'),
                    ),
                    TextField(
                      controller: affiliationCtl,
                      decoration: const InputDecoration(
                        labelText: 'Affiliation',
                      ),
                    ),
                    TextField(
                      controller: institutionCtl,
                      decoration: const InputDecoration(
                        labelText: 'Institution',
                      ),
                    ),
                    TextField(
                      controller: specializationCtl,
                      decoration: const InputDecoration(
                        labelText: 'Specialization',
                      ),
                    ),
                    Row(
                      children: [
                        const Text('Cross-skilled'),
                        const Spacer(),
                        Switch(
                          value: cross,
                          onChanged: (v) => setState(() => cross = v),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(ctx).pop();
                final updated = participant.copyWith(
                  fullName: nameCtl.text.trim(),
                  email: emailCtl.text.trim(),
                  affiliation: affiliationCtl.text.trim(),
                  institution: institutionCtl.text.trim(),
                  specialization: specializationCtl.text.trim(),
                  crossSkillTrained: cross,
                );
                try {
                  await ref
                      .read(participantListProvider.notifier)
                      .updateParticipant(updated);
                  if (!Navigator.of(context).mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Participant updated')),
                  );
                  ref.invalidate(participantDetailProvider(participantId));
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Update failed: $e')));
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
