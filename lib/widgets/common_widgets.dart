import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

// ─── Section Wrapper ────────────────────────────────────────────────
class SectionWrapper extends StatelessWidget {
  final Widget child;
  final Color? color;
  final EdgeInsets? padding;
  const SectionWrapper({super.key, required this.child, this.color, this.padding});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final hPad = w > 1100 ? 120.0 : w > 700 ? 48.0 : 20.0;
    return Container(
      color: color ?? AppTheme.background,
      padding: padding ?? EdgeInsets.symmetric(horizontal: hPad, vertical: 64),
      child: child,
    );
  }
}

// ─── Section Title ───────────────────────────────────────────────────
class SectionTitle extends StatelessWidget {
  final String title, subtitle;
  final bool centerAlign;
  const SectionTitle({super.key, required this.title, this.subtitle = '', this.centerAlign = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: centerAlign ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(title, textAlign: centerAlign ? TextAlign.center : TextAlign.start,
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Container(width: 48, height: 3, decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(2))),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(subtitle, textAlign: centerAlign ? TextAlign.center : TextAlign.start,
              style: Theme.of(context).textTheme.bodyLarge, maxLines: 4),
        ],
        const SizedBox(height: 40),
      ],
    );
  }
}

// ─── Info Card ───────────────────────────────────────────────────────
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title, body;
  final Color? iconColor;
  const InfoCard({super.key, required this.icon, required this.title, required this.body, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: (iconColor ?? AppTheme.primary).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: iconColor ?? AppTheme.primary, size: 28),
        ),
        const SizedBox(height: 16),
        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
        const SizedBox(height: 8),
        Text(body, style: Theme.of(context).textTheme.bodyMedium),
      ]),
    );
  }
}

// ─── Stat Badge ──────────────────────────────────────────────────────
class StatBadge extends StatelessWidget {
  final String value, label;
  const StatBadge({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(fontSize: 13, color: Colors.white70)),
    ]);
  }
}

// ─── Footer ──────────────────────────────────────────────────────────
class KBFooter extends StatelessWidget {
  const KBFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.textDark,
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
      child: Column(children: [
        Wrap(alignment: WrapAlignment.spaceBetween, spacing: 32, runSpacing: 32, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Kind Being NGO', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('Compassion in Action — Building a\nbetter society together.', style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.6)),
          ]),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Quick Links', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
            const SizedBox(height: 12),
            ...[['Home', '/'], ['About Us', '/about'], ['Our Work', '/our-work'], ['Contact', '/contact']]
                .map((e) => GestureDetector(
                      onTap: () => Navigator.pushNamed(context, e[1]),
                      child: Padding(padding: const EdgeInsets.only(bottom: 6),
                          child: Text(e[0], style: const TextStyle(color: Colors.white60, fontSize: 13))),
                    )),
          ]),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Contact', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
            SizedBox(height: 12),
            Text('📧 hello@kindbeing.org', style: TextStyle(color: Colors.white60, fontSize: 13)),
            SizedBox(height: 6),
            Text('📞 +91 98765 43210', style: TextStyle(color: Colors.white60, fontSize: 13)),
            SizedBox(height: 6),
            Text('📍 New Delhi, India', style: TextStyle(color: Colors.white60, fontSize: 13)),
          ]),
        ]),
        const SizedBox(height: 32),
        const Divider(color: Colors.white12),
        const SizedBox(height: 16),
        const Text('© 2025 Kind Being NGO. All rights reserved. | An academic project.', style: TextStyle(color: Colors.white38, fontSize: 12)),
      ]),
    );
  }
}

// ─── Hero Banner ─────────────────────────────────────────────────────
class HeroBanner extends StatelessWidget {
  final String title, subtitle, btnLabel, btnRoute;
  const HeroBanner({super.key, required this.title, required this.subtitle, required this.btnLabel, required this.btnRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 80),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: Colors.white, height: 1.2)),
        const SizedBox(height: 16),
        Text(subtitle, style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.7), maxLines: 4),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, btnRoute),
          style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accent, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
          child: Text(btnLabel, style: const TextStyle(fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}
