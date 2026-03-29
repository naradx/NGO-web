import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KBNavBar(currentRoute: '/'),
      endDrawer: const KBDrawer(),
      body: SingleChildScrollView(
        child: Column(children: [
          // Hero
          HeroBanner(
            title: 'Kindness Is\nOur Strength.',
            subtitle: 'Kind Being is a grassroots NGO dedicated to uplifting communities through education, health, and human connection. Join us — every act of kindness creates a ripple.',
            btnLabel: 'Get Involved →',
            btnRoute: '/get-involved',
          ),

          // Stats
          Container(
            color: AppTheme.primary,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 48),
            child: const Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: 40, runSpacing: 24,
              children: [
                StatBadge(value: '5,000+', label: 'Lives Impacted'),
                StatBadge(value: '120+', label: 'Volunteers'),
                StatBadge(value: '30+', label: 'Initiatives'),
                StatBadge(value: '8', label: 'Years of Service'),
              ],
            ),
          ),

          // Mission snippet
          SectionWrapper(
            child: Column(children: [
              const SectionTitle(title: 'What We Stand For', subtitle: 'Our work is rooted in three pillars: Education, Health, and Community Empowerment.'),
              Wrap(spacing: 24, runSpacing: 24, alignment: WrapAlignment.center, children: const [
                SizedBox(width: 300, child: InfoCard(icon: Icons.school, title: 'Education for All', body: 'We run free tutoring centres, scholarship drives, and digital literacy programs for underprivileged children and youth.')),
                SizedBox(width: 300, child: InfoCard(icon: Icons.health_and_safety, title: 'Community Health', body: 'Free health camps, mental wellness drives, and hygiene awareness programs in underserved localities.')),
                SizedBox(width: 300, child: InfoCard(icon: Icons.groups, title: 'Community Building', body: 'Skill development workshops, women empowerment sessions, and neighbourhood clean-up drives.', iconColor: AppTheme.accent)),
              ]),
            ]),
          ),

          // CTA
          Container(
            width: double.infinity,
            color: const Color(0xFFF1F8E9),
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 48),
            child: Column(children: [
              const Text('Ready to Make a Difference?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
              const SizedBox(height: 12),
              const Text('Whether you are a student, a professional, or simply a kind soul — there is a place for you here.', style: TextStyle(color: AppTheme.textLight, fontSize: 15), textAlign: TextAlign.center),
              const SizedBox(height: 28),
              Wrap(spacing: 16, runSpacing: 12, alignment: WrapAlignment.center, children: [
                ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/get-involved'), child: const Text('Volunteer Now')),
                OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/about'),
                  style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14)),
                  child: const Text('Learn More'),
                ),
              ]),
            ]),
          ),

          const KBFooter(),
        ]),
      ),
    );
  }
}
