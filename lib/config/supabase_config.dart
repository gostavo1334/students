import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://sfpwajhykrvrovwtzibu.supabase.co';
  static const String supabaseAnonKey =
      'sb_publishable_o_nTN_K72c7inYm11GXeTw_kOqatdrC';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey, // ✅ Use anonKey for version 2.15.4
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
