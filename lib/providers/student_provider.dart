import 'package:flutter/foundation.dart';
import '../models/student.dart';
import '../config/supabase_config.dart';

class StudentProvider with ChangeNotifier {
  List<Student> _students = [];
  bool _isLoading = false;

  List<Student> get students => _students;
  bool get isLoading => _isLoading;

  // Fetch students from Supabase
  Future<void> fetchStudents() async {
    _isLoading = true;
    notifyListeners();

    try {
      final supabase = SupabaseConfig.client;
      final response = await supabase
          .from('students')
          .select()
          .order('id', ascending: true);

      _students = response.map((json) => Student.fromJson(json)).toList();
      debugPrint('Fetched students: $_students');
    } catch (e) {
      debugPrint('Error fetching students: $e');
      _students = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add a new student
  // Inside StudentProvider
  Future<void> addStudent(Student student) async {
    _isLoading = true;
    notifyListeners();

    try {
      final supabase = SupabaseConfig.client;
      await supabase.from('students').insert(student.toJson());

      // Refresh the list to include the new student
      await fetchStudents();
    } catch (e) {
      debugPrint('Error adding student: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update an existing student
  Future<void> updateStudent(Student student) async {
    _isLoading = true;
    notifyListeners();

    try {
      final supabase = SupabaseConfig.client;
      await supabase
          .from('students')
          .update(student.toJson())
          .eq('id', student.id!);

      // Refresh the list after updating
      await fetchStudents();
    } catch (e) {
      debugPrint('Error updating student: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Delete a student by ID
  Future<void> deleteStudent(int id) async {
    _isLoading = true;
    notifyListeners();

    try {
      final supabase = SupabaseConfig.client;
      await supabase.from('students').delete().eq('id', id);

      // Refresh the list after deletion
      await fetchStudents();
    } catch (e) {
      debugPrint('Error deleting student: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
