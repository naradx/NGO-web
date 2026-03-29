import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KBNavBar(currentRoute: '/about'),
      endDrawer: const KBDrawer(),
      body: SingleChildScrollView(
        child: Column(children: [
          // Page Header
          _pageHeader('About Us', 'Our story, mission, vision, and the values that guide everything we do.'),

          // Story
          SectionWrapper(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SectionTitle(title: 'Our Story', centerAlign: false),
              const Text(
                'Kind Being was founded in 2017 by a small group of college students who believed that compassion, when organised, can reshape communities. What started as weekend food drives in South Delhi quickly grew into a full-fledged NGO with structured programs in education, health, and skill development.\n\n'
                'Today, Kind Being operates across 12 localities, supported by over 120 active volunteers and guided by the simple conviction that every human being deserves dignity and opportunity.',
                style: TextStyle(fontSize: 15, color: AppTheme.textLight, height: 1.8),
              ),
            ]),
          ),

          // Mission, Vision, Objectives
          SectionWrapper(
            color: const Color(0xFFF1F8E9),
            child: Column(children: [
              const SectionTitle(title: 'Mission, Vision & Objectives'),
              Wrap(spacing: 24, runSpacing: 24, alignment: WrapAlignment.center, children: const [
                SizedBox(width: 300, child: InfoCard(
                  icon: Icons.flag,
                  title: 'Our Mission',
                  body: 'To empower marginalised individuals and communities through inclusive education, healthcare access, and skill-based livelihood programs — fostering self-reliance and social equity.',
                )),
                SizedBox(width: 300, child: InfoCard(
                  icon: Icons.visibility,
                  title: 'Our Vision',
                  body: 'A compassionate, inclusive society where every individual — regardless of background — has equal access to opportunities that enable them to live a dignified and fulfilling life.',
                  iconColor: AppTheme.accent,
                )),
                SizedBox(width: 300, child: InfoCard(
                  icon: Icons.track_changes,
                  title: 'Our Objectives',
                  body: '• Provide quality education support\n• Run free health awareness camps\n• Skill-up youth for employment\n• Promote gender equality\n• Build sustainable communities',
                  iconColor: Colors.teal,
                )),
              ]),
            ]),
          ),

          // Values
          SectionWrapper(
            child: Column(children: [
              const SectionTitle(title: 'Core Values'),
              Wrap(spacing: 16, runSpacing: 16, alignment: WrapAlignment.center, children: [
                for (final v in [
                  ['💚', 'Compassion', 'We lead with empathy in every interaction.'],
                  ['🤝', 'Integrity', 'Transparency and honesty guide our work.'],
                  ['🌍', 'Inclusivity', 'Everyone belongs and every voice matters.'],
                  ['🔥', 'Impact', 'We measure success by real change on the ground.'],
                ])
                  SizedBox(width: 200,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
                      child: Column(children: [
                        Text(v[0], style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 10),
                        Text(v[1], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppTheme.textDark)),
                        const SizedBox(height: 6),
                        Text(v[2], textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: AppTheme.textLight)),
                      ]),
                    ),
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

Widget _pageHeader(String title, String subtitle) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 48),
    decoration: const BoxDecoration(
      gradient: LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF388E3C)], begin: Alignment.topLeft, end: Alignment.bottomRight),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white)),
      const SizedBox(height: 10),
      Text(subtitle, style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.6)),
    ]),
  );
}
