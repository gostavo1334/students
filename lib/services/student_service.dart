import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/student.dart';
import '../config/supabase_config.dart'; // Add this import

class StudentService {
  // ✅ Use SupabaseConfig.client instead of Supabase.instance.client
  SupabaseClient get _supabase => Supabase.instance.client;

  /// Get all students
  Future<List<Student>> getStudents() async {
    try {
      final response = await _supabase
          .from('students')
          .select()
          .order('id', ascending: true);

      return response.map((json) => Student.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load students: $e');
    }
  }

  /// Add a student
  Future<void> addStudent(Student student) async {
    try {
      await _supabase.from('students').insert(student.toJson());
    } catch (e) {
      throw Exception('Failed to add student: $e');
    }
  }

  /// Update student
  Future<void> updateStudent(Student student) async {
    try {
      await _supabase
          .from('students')
          .update(student.toJson())
          .eq('id', student.id!);
    } catch (e) {
      throw Exception('Failed to update student: $e');
    }
  }

  /// Delete student
  Future<void> deleteStudent(int id) async {
    try {
      await _supabase.from('students').delete().eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete student: $e');
    }
  }
}
