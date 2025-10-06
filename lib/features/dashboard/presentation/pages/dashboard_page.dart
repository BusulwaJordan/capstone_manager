import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/empty_state_widget.dart';
import 'package:capstone_manager/core/widgets/stat_card.dart';
import 'package:capstone_manager/data/models/program_model.dart';
import 'package:capstone_manager/data/models/project_model.dart';
import 'package:capstone_manager/data/models/facility_model.dart';
import 'package:capstone_manager/features/programs/providers/program_provider.dart';
import 'package:capstone_manager/features/projects/providers/project_provider.dart';
import 'package:capstone_manager/features/facilities/providers/facility_provider.dart';
import 'package:capstone_manager/features/programs/presentation/widgets/program_form_dialog.dart';
import 'package:capstone_manager/features/projects/presentation/widgets/project_form_dialog.dart';
import 'package:capstone_manager/features/facilities/presentation/widgets/facility_form_dialog.dart';
import 'package:capstone_manager/features/participants/presentation/widgets/participant_form_dialog.dart';
import 'package:capstone_manager/features/participants/providers/participant_provider.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programsAsync = ref.watch(programListProvider);
    final projectsAsync = ref.watch(projectListProvider);
    final facilitiesAsync = ref.watch(facilityListProvider);
    final participantsAsync = ref.watch(participantListProvider);

    return AppScaffold(
      title: 'Dashboard',
      showBackButton: false,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Statistics Grid
            _buildStatisticsGrid(
              context,
              programsAsync,
              projectsAsync,
              facilitiesAsync,
              participantsAsync,
            ),
            const SizedBox(height: 24),

            // Quick Actions
            _buildQuickActions(context, ref),
            const SizedBox(height: 24),

            // Recent Projects
            _buildRecentProjects(context, projectsAsync),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticsGrid(
    BuildContext context,
    AsyncValue<List<Program>> programsAsync,
    AsyncValue<List<Project>> projectsAsync,
    AsyncValue<List<Facility>> facilitiesAsync,
    AsyncValue<List<dynamic>> participantsAsync,
  ) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      children: [
        StatCard(
          title: 'Programs',
          value: programsAsync.maybeWhen(
            data: (programs) => programs.length.toString(),
            orElse: () => '--',
          ),
          icon: Icons.school,
          color: Colors.blue,
          onTap: () => context.push('/programs'),
        ),
        StatCard(
          title: 'Projects',
          value: projectsAsync.maybeWhen(
            data: (projects) => projects.length.toString(),
            orElse: () => '--',
          ),
          icon: Icons.work,
          color: Colors.green,
          onTap: () => context.push('/projects'),
        ),
        StatCard(
          title: 'Facilities',
          value: facilitiesAsync.maybeWhen(
            data: (facilities) => facilities.length.toString(),
            orElse: () => '--',
          ),
          icon: Icons.business,
          color: Colors.orange,
          onTap: () => context.push('/facilities'),
        ),
        StatCard(
          title: 'Participants',
          value: participantsAsync.maybeWhen(
            data: (participants) => participants.length.toString(),
            orElse: () => '--',
          ),
          icon: Icons.people,
          color: Colors.purple,
          onTap: () => context.push('/participants'),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.blueGrey,
          ),
        ),
        const SizedBox(height: 16),
        GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 3,
          ),
          children: [
            _buildActionButton('Add Program', Icons.add, Colors.blue, () {
              showDialog(
                context: context,
                builder: (context) => ProgramFormDialog(
                  onSave: (program) async {
                    await ref
                        .read(programListProvider.notifier)
                        .addProgram(program);
                  },
                ),
              );
            }),
            _buildActionButton(
              'Create Project',
              Icons.add_chart,
              Colors.green,
              () {
                showDialog(
                  context: context,
                  builder: (context) => ProjectFormDialog(
                    onSave: (project) async {
                      await ref
                          .read(projectListProvider.notifier)
                          .addProject(project);
                    },
                  ),
                );
              },
            ),
            _buildActionButton(
              'Register Facility',
              Icons.add_business,
              Colors.orange,
              () {
                showDialog(
                  context: context,
                  builder: (context) => FacilityFormDialog(
                    onSave: (facility) async {
                      await ref
                          .read(facilityListProvider.notifier)
                          .addFacility(facility);
                    },
                  ),
                );
              },
            ),
            _buildActionButton(
              'Add Participant',
              Icons.person_add,
              Colors.purple,
              () {
                showDialog(
                  context: context,
                  builder: (context) => ParticipantFormDialog(
                    onSave: (participant) async {
                      await ref
                          .read(participantListProvider.notifier)
                          .addParticipant(participant);
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentProjects(
    BuildContext context,
    AsyncValue<List<Project>> projectsAsync,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Projects',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.blueGrey,
          ),
        ),
        const SizedBox(height: 16),
        projectsAsync.when(
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) => Text('Error: $error'),
          data: (projects) {
            final recentProjects = projects.take(3).toList();
            if (recentProjects.isEmpty) {
              return const EmptyStateWidget(
                icon: Icons.work_outline,
                title: 'No Projects',
                message: 'Create your first project to get started',
              );
            }

            return Column(
              children: recentProjects
                  .map(
                    (project) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.work, color: Colors.blue),
                        title: Text(project.title),
                        subtitle: Text(project.natureOfProject),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            context.push('/projects/${project.projectId}'),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }

  // Quick action dialogs are handled inline in _buildQuickActions to have access to WidgetRef
}
