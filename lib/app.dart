import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/job_list_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SUKIE',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const JobListScreen(),
    );
  }
}
