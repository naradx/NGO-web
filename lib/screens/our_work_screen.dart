import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_theme.dart';

class OurWorkScreen extends StatelessWidget {
  const OurWorkScreen({super.key});

  static const List<Map<String, dynamic>> programs = [
    {
      'icon': Icons.menu_book,
      'title': 'Shiksha Kiran – Education Drive',
      'desc': 'Free tutoring for Class 6–12 students from low-income families. Covers Maths, Science, and English with trained volunteer educators.',
      'impact': '1,200+ students supported',
      'color': Colors.indigo,
    },
    {
      'icon': Icons.local_hospital,
      'title': 'Arogya Camp – Health Initiative',
      'desc': 'Monthly free health check-up camps in partnership with local clinics. Covers general check-ups, blood tests, eye tests, and counselling.',
      'impact': '800+ patients served yearly',
      'color': Colors.red,
    },
    {
      'icon': Icons.work,
      'title': 'HunarUp – Skill Development',
      'desc': 'Vocational training in tailoring, computer basics, and spoken English for unemployed youth and women.',
      'impact': '300+ trained & placed',
      'color': Colors.orange,
    },
    {
      'icon': Icons.woman,
      'title': 'Shakti – Women Empowerment',
      'desc': 'Awareness sessions on legal rights, self-defence workshops, and entrepreneurship support for women.',
      'impact': '200+ women impacted',
      'color': Colors.purple,
    },
    {
      'icon': Icons.eco,
      'title': 'Harit Bharat – Environment Drive',
      'desc': 'Tree plantation drives, neighbourhood cleanliness campaigns, and plastic-free awareness initiatives.',
      'impact': '5,000+ trees planted',
      'color': Colors.teal,
    },
    {
      'icon': Icons.food_bank,
      'title': 'Aahar – Food Distribution',
      'desc': 'Weekly food distribution to homeless individuals and daily-wage workers. Runs every Sunday at 3 locations in Delhi.',
      'impact': '10,000+ meals served',
      'color': Colors.amber,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KBNavBar(currentRoute: '/our-work'),
      endDrawer: const KBDrawer(),
      body: SingleChildScrollView(
        child: Column(children: [
          _pageHeader('Our Work', 'From classrooms to clinics — here is how Kind Being creates impact every single day.'),

          SectionWrapper(
            child: Column(children: [
              const SectionTitle(title: 'Our Programs & Initiatives', subtitle: 'Six core programs designed to address real, ground-level challenges faced by communities in Delhi.'),
              Wrap(spacing: 24, runSpacing: 24, alignment: WrapAlignment.center,
                children: programs.map((p) => SizedBox(
                  width: 320,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4))]),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: (p['color'] as Color).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                            child: Icon(p['icon'] as IconData, color: p['color'] as Color, size: 24)),
                        const SizedBox(width: 12),
                        Expanded(child: Text(p['title'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppTheme.textDark))),
                      ]),
                      const SizedBox(height: 14),
                      Text(p['desc'] as String, style: const TextStyle(fontSize: 13, color: AppTheme.textLight, height: 1.6)),
                      const SizedBox(height: 14),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(20)),
                          child: Text('📊 ${p['impact']}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary))),
                    ]),
                  ),
                )).toList(),
              ),
            ]),
          ),

          // Impact stats
          Container(
            color: AppTheme.primary,
            padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 48),
            child: Column(children: [
              const Text('Our Collective Impact', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
              const SizedBox(height: 32),
              const Wrap(spacing: 48, runSpacing: 24, alignment: WrapAlignment.center, children: [
                StatBadge(value: '5,000+', label: 'Lives Touched'),
                StatBadge(value: '12', label: 'Communities Served'),
                StatBadge(value: '30+', label: 'Active Programs'),
                StatBadge(value: '120+', label: 'Volunteers'),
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
    decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF388E3C)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white)),
      const SizedBox(height: 10),
      Text(subtitle, style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.6)),
    ]),
  );
}
