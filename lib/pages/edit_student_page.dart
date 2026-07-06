import 'package:flutter/material.dart';
import '../models/student.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class EditStudentPage extends StatefulWidget {
  final Student student;

  const EditStudentPage({super.key, required this.student});

  @override
  State<EditStudentPage> createState() => _EditStudentPageState();
}

class _EditStudentPageState extends State<EditStudentPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController majorController;
  late TextEditingController gpaController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController imageController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.student.name);
    majorController = TextEditingController(text: widget.student.major);
    gpaController = TextEditingController(text: widget.student.gpa.toString());
    emailController = TextEditingController(text: widget.student.email);
    phoneController = TextEditingController(text: widget.student.phone);
    imageController = TextEditingController(text: widget.student.image);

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

  void updateStudent() {
    if (_formKey.currentState!.validate()) {
      final updatedStudent = widget.student.copyWith(
        name: nameController.text,
        major: majorController.text,
        gpa: double.parse(gpaController.text),
        email: emailController.text,
        phone: phoneController.text,
        image: imageController.text,
      );

      // TODO:
      // Provider.of<StudentProvider>(context, listen: false)
      //     .updateStudent(updatedStudent);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Student updated successfully")),
      );

      Navigator.pop(context, updatedStudent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Student"),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: imageController.text.isNotEmpty
                    ? NetworkImage(imageController.text)
                    : null,
                child: imageController.text.isEmpty
                    ? const Icon(Icons.person, size: 60)
                    : null,
              ),

              const SizedBox(height: 20),

              CustomTextField(
                controller: imageController,
                labelText: "Image URL",
                prefixIcon: Icons.image,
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
                keyboardType: TextInputType.number,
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
                text: "Update Student",
                icon: Icons.save,
                onPressed: updateStudent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
