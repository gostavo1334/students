import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/student_provider.dart';
import 'pages/dashboard_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => StudentProvider(),
      child: const StudentDashboardApp(),
    ),
  );
}

class StudentDashboardApp extends StatelessWidget {
  const StudentDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const DashboardPage());
  }
}
