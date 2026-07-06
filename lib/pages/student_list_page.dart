import 'package:flutter/material.dart';
//import '../models/student.dart';
import '../widgets/student_list_card.dart';
import 'add_student_page.dart';
import 'edit_student_page.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<StudentProvider>(context, listen: false).fetchStudents();
    });
  }

  Future<void> deleteStudent(int id) async {
    await Provider.of<StudentProvider>(
      context,
      listen: false,
    ).deleteStudent(id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Student deleted successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StudentProvider>(context);

    if (provider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final students = provider.students;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Student List"),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),

      body: students.isEmpty
          ? const Center(
              child: Text("No students found", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];

                return StudentListCard(
                  student: student,

                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditStudentPage(student: student),
                      ),
                    );
                  },

                  onDelete: () async {
                    final result = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Delete Student"),
                        content: Text(
                          "Are you sure you want to delete ${student.name}?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text("Cancel"),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text("Delete"),
                          ),
                        ],
                      ),
                    );

                    if (result == true) {
                      await deleteStudent(student.id!);
                    }
                  },
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddStudentPage()),
          );
        },
      ),
    );
  }
}
