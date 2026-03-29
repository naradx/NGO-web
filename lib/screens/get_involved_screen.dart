import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_theme.dart';

class GetInvolvedScreen extends StatelessWidget {
  const GetInvolvedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KBNavBar(currentRoute: '/get-involved'),
      endDrawer: const KBDrawer(),
      body: SingleChildScrollView(
        child: Column(children: [
          _pageHeader('Get Involved', 'There are many ways to contribute — find what works for you.'),

          SectionWrapper(
            child: Column(children: [
              const SectionTitle(title: 'Ways to Contribute', subtitle: 'Whether you have time, skills, or resources — your contribution matters.'),
              Wrap(spacing: 24, runSpacing: 24, alignment: WrapAlignment.center, children: const [
                SizedBox(width: 280, child: InfoCard(icon: Icons.access_time, title: 'Volunteer Your Time', body: 'Join our weekend programs, teach at a Shiksha Kiran centre, or assist at health camps. Even a few hours a month make a difference.')),
                SizedBox(width: 280, child: InfoCard(icon: Icons.attach_money, title: 'Donate', body: 'Your financial contribution funds meals, medical supplies, textbooks, and infrastructure. 100% of donations go directly to programs.', iconColor: AppTheme.accent)),
                SizedBox(width: 280, child: InfoCard(icon: Icons.campaign, title: 'Spread Awareness', body: 'Share our work on social media, organise awareness talks, or help us reach more people who want to contribute.', iconColor: Colors.teal)),
                SizedBox(width: 280, child: InfoCard(icon: Icons.business, title: 'Corporate Partnership', body: 'Partner with us under CSR initiatives. We welcome in-kind donations, sponsorships, and pro bono professional services.', iconColor: Colors.purple)),
              ]),
            ]),
          ),

          // How to volunteer steps
          SectionWrapper(
            color: const Color(0xFFF1F8E9),
            child: Column(children: [
              const SectionTitle(title: 'How to Volunteer — 3 Simple Steps'),
              Wrap(spacing: 32, runSpacing: 24, alignment: WrapAlignment.center, children: [
                for (final step in [
                  ['01', 'Fill the Form', 'Fill our volunteer registration form (link on Contact page) with your name, skills, and availability.'],
                  ['02', 'Orientation Call', 'We schedule a brief 20-min call to understand your interests and match you to the right program.'],
                  ['03', 'Start Volunteering', 'Show up, contribute, and become a part of the Kind Being family!'],
                ])
                  SizedBox(width: 260,
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)]),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(step[0], style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: AppTheme.primary)),
                        const SizedBox(height: 8),
                        Text(step[1], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                        const SizedBox(height: 8),
                        Text(step[2], style: const TextStyle(fontSize: 13, color: AppTheme.textLight, height: 1.6)),
                      ]),
                    ),
                  ),
              ]),
            ]),
          ),

          // Donation CTA
          Container(
            width: double.infinity,
            color: AppTheme.accent,
            padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 48),
            child: Column(children: [
              const Text('Every Rupee Counts', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
              const SizedBox(height: 12),
              const Text('₹500 feeds a family for a week. ₹1,000 buys textbooks for a child. ₹5,000 sponsors a health camp slot.',
                  style: TextStyle(fontSize: 14, color: Colors.white, height: 1.7), textAlign: TextAlign.center),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/contact'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppTheme.accent),
                child: const Text('Contact Us to Donate', style: TextStyle(fontWeight: FontWeight.w700)),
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
