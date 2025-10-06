import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:capstone_manager/core/constants/app_constants.dart';
import 'package:capstone_manager/core/theme/app_theme.dart';
import 'package:capstone_manager/presentation/app_router.dart';

class CapstoneManagerApp extends ConsumerWidget {
  const CapstoneManagerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
