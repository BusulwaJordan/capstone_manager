import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/core/constants/app_constants.dart';
import 'package:capstone_manager/data/datasources/supabase_client.dart';
import 'package:capstone_manager/core/theme/app_theme.dart';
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

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await SupabaseClient.initialize();

  runApp(const ProviderScope(child: CapstoneManagerApp()));
}

class CapstoneManagerApp extends StatelessWidget {
  const CapstoneManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const DashboardPage()),
        GoRoute(
          path: '/programs',
          builder: (context, state) => const ProgramsListPage(),
        ),
        GoRoute(
          path: '/programs/:programId',
          builder: (context, state) {
            final extra = state.extra;
            final programId = extra is String
                ? extra
                : (extra != null
                      ? (extra as dynamic).programId ?? ''
                      : (state.uri.pathSegments.isNotEmpty
                            ? state.uri.pathSegments.last
                            : ''));
            return ProgramDetailPage(programId: programId);
          },
        ),
        GoRoute(
          path: '/facilities',
          builder: (context, state) => const FacilitiesListPage(),
        ),
        GoRoute(
          path: '/facilities/:facilityId',
          builder: (context, state) {
            final extra = state.extra;
            final facilityId = extra is String
                ? extra
                : (extra != null
                      ? (extra as dynamic).facilityId ?? ''
                      : (state.uri.pathSegments.isNotEmpty
                            ? state.uri.pathSegments.last
                            : ''));
            return FacilityDetailPage(facilityId: facilityId);
          },
        ),
        GoRoute(
          path: '/projects',
          builder: (context, state) => const ProjectsListPage(),
        ),
        GoRoute(
          path: '/projects/:projectId',
          builder: (context, state) {
            final extra = state.extra;
            final projectId = extra is String
                ? extra
                : (extra != null
                      ? (extra as dynamic).projectId ?? ''
                      : (state.uri.pathSegments.isNotEmpty
                            ? state.uri.pathSegments.last
                            : ''));
            return ProjectDetailPage(projectId: projectId);
          },
        ),
        GoRoute(
          path: '/participants',
          builder: (context, state) => const ParticipantsListPage(),
        ),
        GoRoute(
          path: '/participants/:participantId',
          builder: (context, state) {
            final extra = state.extra;
            final participantId = extra is String
                ? extra
                : (extra != null
                      ? (extra as dynamic).participantId ?? ''
                      : (state.uri.pathSegments.isNotEmpty
                            ? state.uri.pathSegments.last
                            : ''));
            return ParticipantDetailPage(participantId: participantId);
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
