import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/core/widgets/empty_state_widget.dart';
import 'package:capstone_manager/core/widgets/search_field.dart';
import 'package:capstone_manager/data/models/project_model.dart';
import 'package:capstone_manager/features/projects/providers/project_provider.dart';
import 'package:capstone_manager/features/projects/presentation/widgets/project_card.dart';
import 'package:capstone_manager/features/projects/presentation/widgets/project_form_dialog.dart';

class ProjectsListPage extends ConsumerStatefulWidget {
  const ProjectsListPage({super.key});

  @override
  ConsumerState<ProjectsListPage> createState() => _ProjectsListPageState();
}

class _ProjectsListPageState extends ConsumerState<ProjectsListPage> {
  final _searchController = TextEditingController();
  String _query = '';
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(projectListProvider.notifier).refresh();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      setState(() => _query = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  Widget build(BuildContext context) {
    final projectsAsync = ref.watch(projectListProvider);

    return AppScaffold(
      title: 'Projects',
      actions: [
        IconButton(
          icon: const Icon(Icons.filter_list, color: Colors.white),
          onPressed: _showFilterDialog,
        ),
      ],
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showAddProjectDialog(context),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchField(
              onChanged: (value) => _onSearchChanged(),
              hintText: 'Search projects...',
            ),
          ),
          Expanded(
            child: projectsAsync.when(
              loading: () => const LoadingShimmer(),
              error: (error, stack) => ErrorRetryWidget(
                error: error.toString(),
                onRetry: () => ref.read(projectListProvider.notifier).refresh(),
              ),
              data: (projects) {
                final displayProjects = _query.isEmpty
                    ? projects
                    : projects.where((project) {
                        final q = _query;
                        return project.title.toLowerCase().contains(q) ||
                            project.description.toLowerCase().contains(q) ||
                            project.innovationFocus.toLowerCase().contains(q);
                      }).toList();

                if (displayProjects.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.work_outline,
                    title: 'No Projects',
                    message: _searchController.text.isEmpty
                        ? 'Get started by creating your first project'
                        : 'No projects found for "${_searchController.text}"',
                    onAction: _searchController.text.isEmpty
                        ? () => _showAddProjectDialog(context)
                        : null,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      await ref.read(projectListProvider.notifier).refresh();
                    } catch (e) {
                      if (!mounted) return;
                      messenger.showSnackBar(
                        SnackBar(content: Text('Refresh failed: $e')),
                      );
                    }
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: displayProjects.length,
                    itemBuilder: (context, index) {
                      final project = displayProjects[index];
                      return ProjectCard(
                        project: project,
                        onTap: () => context.push(
                          '/projects/${project.projectId}',
                          extra: project,
                        ),
                        onEdit: () => _showEditProjectDialog(context, project),
                        onDelete: () => _showDeleteDialog(context, project),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAddProjectDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ProjectFormDialog(
        onSave: (project) async {
          final messenger = ScaffoldMessenger.of(context);
          Navigator.of(context).pop();
          try {
            await ref.read(projectListProvider.notifier).addProject(project);
            if (!mounted) return;
            messenger.showSnackBar(
              const SnackBar(content: Text('Project created')),
            );
          } catch (e) {
            if (!mounted) return;
            messenger.showSnackBar(
              SnackBar(content: Text('Failed to create project: $e')),
            );
          }
        },
      ),
    );
  }

  void _showEditProjectDialog(BuildContext context, Project project) {
    showDialog(
      context: context,
      builder: (context) => ProjectFormDialog(
        project: project,
        onSave: (updatedProject) async {
          final messenger = ScaffoldMessenger.of(context);
          Navigator.of(context).pop();
          try {
            await ref
                .read(projectListProvider.notifier)
                .updateProject(updatedProject);
            if (!mounted) return;
            messenger.showSnackBar(
              const SnackBar(content: Text('Project updated')),
            );
          } catch (e) {
            if (!mounted) return;
            messenger.showSnackBar(
              SnackBar(content: Text('Failed to update project: $e')),
            );
          }
        },
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, Project project) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Project'),
        content: Text('Are you sure you want to delete "${project.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              Navigator.of(context).pop();
              try {
                await ref
                    .read(projectListProvider.notifier)
                    .deleteProject(project.projectId);
                if (!mounted) return;
                messenger.showSnackBar(
                  const SnackBar(content: Text('Project deleted')),
                );
              } catch (e) {
                if (!mounted) return;
                messenger.showSnackBar(
                  SnackBar(content: Text('Failed to delete project: $e')),
                );
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Projects'),
        content: const Text('Filter by program, facility, or status...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
