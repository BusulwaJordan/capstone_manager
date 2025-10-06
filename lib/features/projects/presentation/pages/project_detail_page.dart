import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/data/models/project_model.dart';
import 'package:capstone_manager/data/models/project_participant_model.dart';
import 'package:capstone_manager/data/models/outcome_model.dart';
import 'package:capstone_manager/features/projects/providers/project_provider.dart';
import 'package:capstone_manager/features/outcomes/providers/outcome_provider.dart';
import 'package:capstone_manager/features/outcomes/presentation/widgets/outcome_form_dialog.dart';
import 'package:capstone_manager/features/participants/providers/participant_provider.dart';

class ProjectDetailPage extends ConsumerStatefulWidget {
  final String projectId;

  const ProjectDetailPage({super.key, required this.projectId});

  @override
  ConsumerState<ProjectDetailPage> createState() => _ProjectDetailPageState();
}

class _ProjectDetailPageState extends ConsumerState<ProjectDetailPage> {
  @override
  Widget build(BuildContext context) {
    final projectAsync = ref.watch(projectDetailProvider(widget.projectId));
    final participantsAsync = ref.watch(
      projectParticipantsProvider(widget.projectId),
    );
    final outcomesAsync = ref.watch(projectOutcomesProvider(widget.projectId));

    return projectAsync.when(
      loading: () =>
          AppScaffold(title: 'Project Details', body: const LoadingShimmer()),
      error: (error, stack) => AppScaffold(
        title: 'Project Details',
        body: ErrorRetryWidget(
          error: error.toString(),
          onRetry: () => ref.refresh(projectDetailProvider(widget.projectId)),
        ),
      ),
      data: (project) {
        return AppScaffold(
          title: project.title,
          body: DefaultTabController(
            length: 3,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  child: TabBar(
                    labelColor: Colors.blue,
                    unselectedLabelColor: Colors.grey,
                    tabs: const [
                      Tab(text: 'Overview'),
                      Tab(text: 'Team'),
                      Tab(text: 'Outcomes'),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildOverviewTab(project),
                      _buildTeamTab(participantsAsync),
                      _buildOutcomesTab(outcomesAsync),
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

  Widget _buildOverviewTab(Project project) {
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
                    project.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailItem(
                    'Nature of Project',
                    project.natureOfProject,
                  ),
                  const SizedBox(height: 8),
                  _buildDetailItem('Innovation Focus', project.innovationFocus),
                  const SizedBox(height: 8),
                  _buildDetailItem('Prototype Stage', project.prototypeStage),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                    'Testing Requirements',
                    project.testingRequirements,
                  ),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                    'Commercialization Plan',
                    project.commercializationPlan,
                  ),
                  if (project.startDate != null) ...[
                    const SizedBox(height: 8),
                    _buildDetailItem(
                      'Start Date',
                      _formatDate(project.startDate!),
                    ),
                  ],
                  if (project.endDate != null) ...[
                    const SizedBox(height: 8),
                    _buildDetailItem('End Date', _formatDate(project.endDate!)),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamTab(AsyncValue<List<ProjectParticipant>> participantsAsync) {
    return participantsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorRetryWidget(
        error: error.toString(),
        onRetry: () =>
            ref.refresh(projectParticipantsProvider(widget.projectId)),
      ),
      data: (participants) {
        if (participants.isEmpty) {
          return const Center(
            child: Text('No team members assigned to this project'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: participants.length,
          itemBuilder: (context, index) {
            final participant = participants[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue[100],
                  child: Text(
                    (participant.roleOnProject.isNotEmpty
                        ? participant.roleOnProject[0].toUpperCase()
                        : '?'),
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),
                title: ref
                    .watch(participantDetailProvider(participant.participantId))
                    .when(
                      data: (p) => Text(
                        p.fullName,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      loading: () => Text(
                        participant.participantId,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      error: (_, __) => Text(
                        participant.participantId,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(participant.roleOnProject),
                    if (participant.skillRole.isNotEmpty)
                      Text('Skill: ${participant.skillRole}'),
                  ],
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Navigate to participant detail
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildOutcomesTab(AsyncValue<List<Outcome>> outcomesAsync) {
    return outcomesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorRetryWidget(
        error: error.toString(),
        onRetry: () => ref.refresh(projectOutcomesProvider(widget.projectId)),
      ),
      data: (outcomes) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: () => _showAddOutcomeDialog(context),
                icon: const Icon(Icons.add),
                label: const Text('Add Outcome'),
              ),
            ),
            if (outcomes.isEmpty)
              const Expanded(
                child: Center(
                  child: Text('No outcomes recorded for this project'),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: outcomes.length,
                  itemBuilder: (context, index) {
                    final outcome = outcomes[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: _getOutcomeIcon(outcome.outcomeType),
                        title: Text(outcome.title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(outcome.description),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 8,
                              children: [
                                Chip(
                                  label: Text(outcome.outcomeType),
                                  visualDensity: VisualDensity.compact,
                                ),
                                Chip(
                                  label: Text(outcome.commercializationStatus),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                            if (outcome.qualityCertification != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                'Certification: ${outcome.qualityCertification}',
                              ),
                            ],
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (outcome.artifactLink != null)
                              IconButton(
                                icon: const Icon(Icons.download),
                                onPressed: () {
                                  // Download file
                                },
                              ),
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => OutcomeFormDialog(
                                    projectId: widget.projectId,
                                    outcome: outcome,
                                    onSave: (updated) async {
                                      await ref
                                          .read(
                                            projectOutcomesProvider(
                                              widget.projectId,
                                            ).notifier,
                                          )
                                          .updateOutcome(updated);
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
                                    title: const Text('Delete Outcome'),
                                    content: const Text(
                                      'Are you sure you want to delete this outcome?',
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
                                  try {
                                    await ref
                                        .read(
                                          projectOutcomesProvider(
                                            widget.projectId,
                                          ).notifier,
                                        )
                                        .deleteOutcome(outcome.outcomeId);
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Outcome deleted'),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Failed to delete outcome: $e',
                                          ),
                                        ),
                                      );
                                    }
                                  }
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

  Icon _getOutcomeIcon(String outcomeType) {
    switch (outcomeType) {
      case 'CAD':
        return const Icon(Icons.architecture, color: Colors.blue);
      case 'PCB':
        return const Icon(Icons.memory, color: Colors.green);
      case 'Prototype':
        return const Icon(Icons.build, color: Colors.orange);
      case 'Report':
        return const Icon(Icons.description, color: Colors.purple);
      case 'Business Plan':
        return const Icon(Icons.business, color: Colors.red);
      default:
        return const Icon(Icons.folder, color: Colors.grey);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showAddOutcomeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => OutcomeFormDialog(
        projectId: widget.projectId,
        onSave: (outcome) async {
          await ref
              .read(projectOutcomesProvider(widget.projectId).notifier)
              .addOutcome(outcome);
        },
      ),
    );
  }
}
