import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_theme.dart';

class StudentScreen extends StatelessWidget {
  const StudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KBNavBar(currentRoute: '/students'),
      endDrawer: const KBDrawer(),
      body: SingleChildScrollView(
        child: Column(children: [
          _pageHeader('Student Opportunities', 'Shape your career while changing lives — Kind Being is the perfect platform for socially-conscious students.'),

          SectionWrapper(
            child: Column(children: [
              const SectionTitle(title: 'Why Students Choose Kind Being', subtitle: 'Real experience. Real impact. Real memories.'),
              Wrap(spacing: 24, runSpacing: 24, alignment: WrapAlignment.center, children: const [
                SizedBox(width: 280, child: InfoCard(icon: Icons.workspace_premium, title: 'Certificate of Participation', body: 'Receive an official certificate after completing your volunteering hours — useful for college applications, internships, and more.')),
                SizedBox(width: 280, child: InfoCard(icon: Icons.school, title: 'NGO Internship / HVCO Credit', body: 'We provide official documentation for NGO hours, community service requirements, and HVCO / social internship credits.', iconColor: AppTheme.accent)),
                SizedBox(width: 280, child: InfoCard(icon: Icons.psychology, title: 'Real-World Skills', body: 'Project management, community engagement, communication, and leadership — skills that classrooms rarely teach.', iconColor: Colors.teal)),
                SizedBox(width: 280, child: InfoCard(icon: Icons.people, title: 'Network & Mentorship', body: 'Connect with NGO professionals, social entrepreneurs, and changemakers who can guide your career.', iconColor: Colors.purple)),
              ]),
            ]),
          ),

          // Roles available
          SectionWrapper(
            color: const Color(0xFFF1F8E9),
            child: Column(children: [
              const SectionTitle(title: 'Student Roles Available'),
              Wrap(spacing: 16, runSpacing: 16, alignment: WrapAlignment.center, children: [
                for (final role in [
                  ['📚', 'Teaching Volunteer', 'Tutor students at our Shiksha Kiran centres. Subjects: Maths, Science, English.'],
                  ['📸', 'Media & Content', 'Document our work through photography, social media posts, and short videos.'],
                  ['💻', 'Tech Volunteer', 'Help build and maintain our digital presence — website, app, data tools.'],
                  ['📋', 'Event Coordinator', 'Plan and manage events, health camps, drives, and workshops.'],
                  ['🔬', 'Research Assistant', 'Assist in impact assessment, data collection, and report writing.'],
                  ['🎤', 'Awareness Ambassador', 'Represent Kind Being at college events and spread our mission.'],
                ])
                  SizedBox(width: 280,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(role[0], style: const TextStyle(fontSize: 28)),
                        const SizedBox(width: 14),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(role[1], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppTheme.textDark)),
                          const SizedBox(height: 6),
                          Text(role[2], style: const TextStyle(fontSize: 12, color: AppTheme.textLight, height: 1.5)),
                        ])),
                      ]),
                    ),
                  ),
              ]),
            ]),
          ),

          // Eligibility & commitment
          SectionWrapper(
            child: Column(children: [
              const SectionTitle(title: 'Eligibility & Commitment'),
              Wrap(spacing: 32, runSpacing: 24, alignment: WrapAlignment.center, children: const [
                SizedBox(width: 320, child: InfoCard(icon: Icons.check_circle, title: 'Who Can Apply?', body: 'Any student from Class 9 onwards, undergraduate, postgraduate, or diploma students are welcome. No prior experience needed — just passion and willingness to learn.')),
                SizedBox(width: 320, child: InfoCard(icon: Icons.schedule, title: 'Time Commitment', body: 'Minimum 4 hours per week for at least 4 weeks. Flexible scheduling with weekend-first options. Remote roles also available for tech and media.', iconColor: AppTheme.accent)),
              ]),
            ]),
          ),

          // CTA
          Container(
            width: double.infinity,
            color: AppTheme.primary,
            padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 48),
            child: Column(children: [
              const Text('Ready to Begin Your Journey?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
              const SizedBox(height: 12),
              const Text('Write to us at studentsamity@kindbeing.org or visit the Contact page to register as a student volunteer.',
                  style: TextStyle(color: Colors.white70, fontSize: 14), textAlign: TextAlign.center),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/contact'),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accent, foregroundColor: Colors.white),
                child: const Text('Apply Now →', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ]),
          ),

          const KBFooter(),
        ]),
      ),
    );
  }
}

Widget _pageHeader(String title, String subtitle) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 48),
    decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF388E3C)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white)),
      const SizedBox(height: 10),
      Text(subtitle, style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.6)),
    ]),
  );
}
