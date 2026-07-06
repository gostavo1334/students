import 'package:flutter/material.dart';
import '../models/student.dart';
//import '../services/student_service.dart';
import 'package:student_dash/services/student_service.dart';

class StudentProvider extends ChangeNotifier {
  final StudentService _studentService = StudentService();

  List<Student> _students = [];

  List<Student> get students => _students;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  /// Load all students
  Future<void> fetchStudents() async {
    _isLoading = true;
    notifyListeners();

    try {
      _students = await _studentService.getStudents();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Add student
  Future<void> addStudent(Student student) async {
    try {
      await _studentService.addStudent(student);
      await fetchStudents();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Update student
  Future<void> updateStudent(Student student) async {
    try {
      await _studentService.updateStudent(student);
      await fetchStudents();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Delete student
  Future<void> deleteStudent(int id) async {
    try {
      await _studentService.deleteStudent(id);
      await fetchStudents();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
