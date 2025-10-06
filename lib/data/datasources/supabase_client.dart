import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:capstone_manager/core/constants/app_constants.dart';

class SupabaseClient {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
  }

  static Supabase get instance => Supabase.instance;
  static dynamic get client => instance.client;
  static dynamic Function(String) get from => instance.client.from;
  static dynamic get auth => instance.client.auth;
  static dynamic get storage => instance.client.storage;
}
