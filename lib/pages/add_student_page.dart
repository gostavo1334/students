import 'package:flutter/material.dart';
import '../models/student.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../config/supabase_config.dart'; // Adjust the path as needed

class AddStudentPage extends StatefulWidget {
  const AddStudentPage({super.key});

  @override
  State<AddStudentPage> createState() => _AddStudentPageState();
}

class _AddStudentPageState extends State<AddStudentPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final majorController = TextEditingController();
  final gpaController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final imageController = TextEditingController();

  @override
  void initState() {
    super.initState();

    imageController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    majorController.dispose();
    gpaController.dispose();
    emailController.dispose();
    phoneController.dispose();
    imageController.dispose();
    super.dispose();
  }

  void saveStudent() async {
    if (_formKey.currentState!.validate()) {
      final student = Student(
        name: nameController.text.trim(),
        major: majorController.text.trim(),
        gpa: double.parse(gpaController.text),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        image: imageController.text.trim(),
      );

      try {
        // Get the Supabase client
        final supabase = SupabaseConfig.client;

        // Insert the student into the 'students' table
        final response = await supabase
            .from('students') // Replace 'students' with your table name
            .insert({
              'name': student.name,
              'major': student.major,
              'gpa': student.gpa,
              'email': student.email,
              'phone': student.phone,
              'image': student.image,
            })
            .select(); // Optional: Returns the inserted row(s)

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Student added successfully!")),
        );

        // Optional: Print the inserted data for debugging
        debugPrint('Inserted student: ${response[0]}');

        // Navigate back
        Navigator.pop(context, student);
      } catch (e) {
        // Show error message
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Failed to add student: $e")));
        debugPrint('Error adding student: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Add Student"),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Student Image Preview
              CircleAvatar(
                radius: 60,
                backgroundImage: imageController.text.isNotEmpty
                    ? NetworkImage(imageController.text)
                    : null,
                child: imageController.text.isEmpty
                    ? const Icon(Icons.person, size: 60)
                    : null,
              ),

              const SizedBox(height: 25),

              CustomTextField(
                controller: imageController,
                labelText: "Image URL",
                prefixIcon: Icons.image,
              ),

              CustomTextField(
                controller: nameController,
                labelText: "Student Name",
                prefixIcon: Icons.person,
              ),

              CustomTextField(
                controller: majorController,
                labelText: "Major",
                prefixIcon: Icons.school,
              ),

              CustomTextField(
                controller: gpaController,
                labelText: "GPA",
                prefixIcon: Icons.grade,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "GPA is required";
                  }

                  final gpa = double.tryParse(value);

                  if (gpa == null) {
                    return "Enter a valid GPA";
                  }

                  if (gpa < 0 || gpa > 4) {
                    return "GPA must be between 0.0 and 4.0";
                  }

                  return null;
                },
              ),

              CustomTextField(
                controller: emailController,
                labelText: "Email",
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),

              CustomTextField(
                controller: phoneController,
                labelText: "Phone",
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 20),

              CustomButton(
                text: "Save Student",
                icon: Icons.save,
                onPressed: saveStudent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
