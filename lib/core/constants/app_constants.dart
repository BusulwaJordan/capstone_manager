class AppConstants {
  static const String appName = 'Capstone Manager';
  static const String appVersion = '1.0.0';

  // Supabase Configuration
  static const String supabaseUrl = 'https://yluaocbyudebfyelxioo.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlsdWFvY2J5dWRlYmZ5ZWx4aW9vIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk0ODkzNTUsImV4cCI6MjA3NTA2NTM1NX0.AXkPMTy4SdHZs58uPunF2gp49Slg7dwnWkBDClsjwLw';

  // App Colors
  static const int primaryColorValue = 0xFF0066CC;
  static const int secondaryColorValue = 0xFF00C9B1;
  static const int accentColorValue = 0xFFFF6B35;

  // App Strings
  static const String noDataAvailable = 'No data available';
  static const String somethingWentWrong = 'Something went wrong';
  static const String tryAgain = 'Try Again';
  static const String success = 'Success';
}

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String programs = '/programs';
  static const String programDetail = '/programs/:id';
  static const String facilities = '/facilities';
  static const String facilityDetail = '/facilities/:id';
  static const String projects = '/projects';
  static const String projectDetail = '/projects/:id';
  static const String participants = '/participants';
  static const String participantDetail = '/participants/:id';
  static const String outcomes = '/outcomes';
}
