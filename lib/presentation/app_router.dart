import 'package:go_router/go_router.dart';
import 'package:capstone_manager/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:capstone_manager/features/programs/presentation/pages/programs_list_page.dart';
import 'package:capstone_manager/features/programs/presentation/pages/program_detail_page.dart';
import 'package:capstone_manager/features/facilities/presentation/pages/facilities_list_page.dart';
import 'package:capstone_manager/features/facilities/presentation/pages/facility_detail_page.dart';
import 'package:capstone_manager/features/projects/presentation/pages/projects_list_page.dart';
import 'package:capstone_manager/features/projects/presentation/pages/project_detail_page.dart';
import 'package:capstone_manager/features/participants/presentation/pages/participants_list_page.dart';
import 'package:capstone_manager/features/participants/presentation/pages/participant_detail_page.dart';

class AppRouter {
  static GoRouter get router => _router;

  static final _router = GoRouter(
    routes: [
      // Dashboard
      GoRoute(path: '/', builder: (context, state) => const DashboardPage()),

      // Programs
      GoRoute(
        path: '/programs',
        builder: (context, state) => const ProgramsListPage(),
      ),
      GoRoute(
        path: '/programs/:id',
        builder: (context, state) {
          final programId = state.pathParameters['id']!;
          return ProgramDetailPage(programId: programId);
        },
      ),

      // Facilities
      GoRoute(
        path: '/facilities',
        builder: (context, state) => const FacilitiesListPage(),
      ),
      GoRoute(
        path: '/facilities/:id',
        builder: (context, state) {
          final facilityId = state.pathParameters['id']!;
          return FacilityDetailPage(facilityId: facilityId);
        },
      ),

      // Projects
      GoRoute(
        path: '/projects',
        builder: (context, state) => const ProjectsListPage(),
      ),
      GoRoute(
        path: '/projects/:id',
        builder: (context, state) {
          final projectId = state.pathParameters['id']!;
          return ProjectDetailPage(projectId: projectId);
        },
      ),

      // Participants
      GoRoute(
        path: '/participants',
        builder: (context, state) => const ParticipantsListPage(),
      ),
      GoRoute(
        path: '/participants/:id',
        builder: (context, state) {
          final participantId = state.pathParameters['id']!;
          return ParticipantDetailPage(participantId: participantId);
        },
      ),
    ],
  );
}
