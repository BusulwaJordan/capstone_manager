import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/core/widgets/empty_state_widget.dart';
import 'package:capstone_manager/data/models/program_model.dart';
import 'package:capstone_manager/features/programs/providers/program_provider.dart';
import 'package:capstone_manager/features/programs/presentation/widgets/program_card.dart';
import 'package:capstone_manager/features/programs/presentation/widgets/program_form_dialog.dart';

class ProgramsListPage extends ConsumerStatefulWidget {
  const ProgramsListPage({super.key});

  @override
  ConsumerState<ProgramsListPage> createState() => _ProgramsListPageState();
}

class _ProgramsListPageState extends ConsumerState<ProgramsListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(programListProvider.notifier).refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final programsAsync = ref.watch(programListProvider);

    return AppScaffold(
      title: 'Programs',
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: () {
            // Implement search
          },
        ),
      ],
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showAddProgramDialog(context),
      ),
      body: programsAsync.when(
        loading: () => const LoadingShimmer(),
        error: (error, stack) => ErrorRetryWidget(
          error: error.toString(),
          onRetry: () => ref.read(programListProvider.notifier).refresh(),
        ),
        data: (programs) {
          if (programs.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.school,
              title: 'No Programs',
              message: 'Get started by creating your first program',
              onAction: () => _showAddProgramDialog(context),
            );
          }

          return RefreshIndicator(
            onRefresh: () => ref.read(programListProvider.notifier).refresh(),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: programs.length,
              itemBuilder: (context, index) {
                final program = programs[index];
                return ProgramCard(
                  program: program,
                  onTap: () => context.push('/programs/${program.programId}'),
                  onEdit: () => _showEditProgramDialog(context, program),
                  onDelete: () => _showDeleteDialog(context, program),
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _showAddProgramDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ProgramFormDialog(
        onSave: (program) async {
          await ref.read(programListProvider.notifier).addProgram(program);
        },
      ),
    );
  }

  void _showEditProgramDialog(BuildContext context, Program program) {
    showDialog(
      context: context,
      builder: (context) => ProgramFormDialog(
        program: program,
        onSave: (updatedProgram) async {
          await ref
              .read(programListProvider.notifier)
              .updateProgram(updatedProgram);
        },
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, Program program) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Program'),
        content: Text('Are you sure you want to delete "${program.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref
                  .read(programListProvider.notifier)
                  .deleteProgram(program.programId);
              Navigator.of(context).pop();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
