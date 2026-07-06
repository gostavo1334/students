import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://sfpwajhykrvrovwtzibu.supabase.co';
  static const String supabaseAnonKey =
      'sb_publishable_o_nTN_K72c7inYm11GXeTw_kOqatdrC';

  static Future<void> initialize() async {
    try {
      await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);

      // Test the connection by fetching a single row from a table
      final supabase = Supabase.instance.client;
      final response = await supabase
          .from(
            'your_table_name',
          ) // Replace with a table that exists in your database
          .select()
          .limit(1);

      if (response.isEmpty) {
        print(
          'Database is connected, but the table is empty or does not exist.',
        );
      } else {
        print('Database is connected! Data: ${response[0]}');
      }
    } catch (e) {
      print('Failed to connect to the database: $e');
    }
  }

  static SupabaseClient get client => Supabase.instance.client;
}
