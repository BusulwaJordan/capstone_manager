import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:capstone_manager/core/widgets/app_scaffold.dart';
import 'package:capstone_manager/core/widgets/loading_shimmer.dart';
import 'package:capstone_manager/core/widgets/error_retry_widget.dart';
import 'package:capstone_manager/core/widgets/empty_state_widget.dart';
import 'package:capstone_manager/core/widgets/search_field.dart';
import 'package:capstone_manager/data/models/participant_model.dart';
import 'package:capstone_manager/features/participants/providers/participant_provider.dart';
import 'package:capstone_manager/features/participants/presentation/widgets/participant_card.dart';
import 'package:capstone_manager/features/participants/presentation/widgets/participant_form_dialog.dart';

class ParticipantsListPage extends ConsumerStatefulWidget {
  const ParticipantsListPage({super.key});

  @override
  ConsumerState<ParticipantsListPage> createState() =>
      _ParticipantsListPageState();
}

class _ParticipantsListPageState extends ConsumerState<ParticipantsListPage> {
  final _searchController = TextEditingController();
  List<Participant> _filteredParticipants = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(participantListProvider.notifier).refresh();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final participantsAsync = ref.read(participantListProvider);
    participantsAsync.whenData((participants) {
      final query = _searchController.text.toLowerCase();
      setState(() {
        _filteredParticipants = participants.where((participant) {
          return participant.fullName.toLowerCase().contains(query) ||
              participant.email.toLowerCase().contains(query) ||
              participant.affiliation.toLowerCase().contains(query);
        }).toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final participantsAsync = ref.watch(participantListProvider);

    return AppScaffold(
      title: 'Participants',
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.person_add),
        onPressed: () => _showAddParticipantDialog(context),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchField(
              onChanged: (value) => _onSearchChanged(),
              hintText: 'Search participants...',
            ),
          ),
          Expanded(
            child: participantsAsync.when(
              loading: () => const LoadingShimmer(),
              error: (error, stack) => ErrorRetryWidget(
                error: error.toString(),
                onRetry: () =>
                    ref.read(participantListProvider.notifier).refresh(),
              ),
              data: (participants) {
                final displayParticipants = _searchController.text.isEmpty
                    ? participants
                    : _filteredParticipants;

                if (displayParticipants.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.people_outline,
                    title: 'No Participants',
                    message: _searchController.text.isEmpty
                        ? 'Get started by adding your first participant'
                        : 'No participants found for "${_searchController.text}"',
                    onAction: _searchController.text.isEmpty
                        ? () => _showAddParticipantDialog(context)
                        : null,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () =>
                      ref.read(participantListProvider.notifier).refresh(),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: displayParticipants.length,
                    itemBuilder: (context, index) {
                      final participant = displayParticipants[index];
                      return ParticipantCard(
                        participant: participant,
                        onTap: () => context.push(
                          '/participants/${participant.participantId}',
                          extra: participant,
                        ),
                        onEdit: () =>
                            _showEditParticipantDialog(context, participant),
                        onDelete: () => _showDeleteDialog(context, participant),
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

  void _showAddParticipantDialog(BuildContext context) {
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
  }

  void _showEditParticipantDialog(
    BuildContext context,
    Participant participant,
  ) {
    showDialog(
      context: context,
      builder: (context) => ParticipantFormDialog(
        participant: participant,
        onSave: (updatedParticipant) async {
          await ref
              .read(participantListProvider.notifier)
              .updateParticipant(updatedParticipant);
        },
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, Participant participant) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Participant'),
        content: Text(
          'Are you sure you want to delete "${participant.fullName}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref
                  .read(participantListProvider.notifier)
                  .deleteParticipant(participant.participantId);
              Navigator.of(context).pop();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
