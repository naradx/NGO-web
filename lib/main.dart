import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/about_screen.dart';
import 'screens/our_work_screen.dart';
import 'screens/get_involved_screen.dart';
import 'screens/student_screen.dart';
import 'screens/contact_screen.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const KindBeingApp());
}

class KindBeingApp extends StatelessWidget {
  const KindBeingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kind Being NGO',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/about': (context) => const AboutScreen(),
        '/our-work': (context) => const OurWorkScreen(),
        '/get-involved': (context) => const GetInvolvedScreen(),
        '/students': (context) => const StudentScreen(),
        '/contact': (context) => const ContactScreen(),
      },
    );
  }
}
