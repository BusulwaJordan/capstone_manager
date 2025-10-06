import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/features/programs/providers/program_provider.dart';
import 'package:capstone_manager/features/projects/providers/project_provider.dart'
    as projects_prov;
import 'package:capstone_manager/features/projects/presentation/widgets/project_card.dart';

class ProgramDetailPage extends ConsumerWidget {
  final String programId;

  const ProgramDetailPage({super.key, required this.programId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programAsync = ref.watch(programDetailProvider(programId));
    final projectsAsync = ref.watch(
      projects_prov.programProjectsListProvider(programId),
    );

    return programAsync.when(
      loading: () =>
          AppScaffold(title: 'Program Details', body: const LoadingShimmer()),
      error: (error, stack) => AppScaffold(
        title: 'Program Details',
        body: ErrorRetryWidget(
          error: error.toString(),
          onRetry: () => ref.refresh(programDetailProvider(programId)),
        ),
      ),
      data: (program) {
        return AppScaffold(
          title: program.name,
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Program Details Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          program.description,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 16),
                        _buildDetailItem(
                          'National Alignment',
                          program.nationalAlignment,
                        ),
                        const SizedBox(height: 8),
                        _buildDetailItem(
                          'Focus Areas',
                          program.focusAreas.join(', '),
                        ),
                        const SizedBox(height: 8),
                        _buildDetailItem('Phases', program.phases.join(', ')),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Projects Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Projects',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to create project with this program pre-selected
                      },
                      child: const Text('Add Project'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                projectsAsync.when(
                  loading: () => const CircularProgressIndicator(),
                  error: (error, stack) =>
                      Text('Error loading projects: $error'),
                  data: (projects) {
                    if (projects.isEmpty) {
                      return const Card(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text(
                            'No projects yet for this program',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      );
                    }

                    return Column(
                      children: projects
                          .map(
                            (projectItem) => ProjectCard(
                              project: projectItem,
                              onTap: () {},
                              onEdit: () {},
                              onDelete: () {},
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),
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
          ),
        ),
        const SizedBox(height: 4),
        Text(value),
      ],
    );
  }
}
