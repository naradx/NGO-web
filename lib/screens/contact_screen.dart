import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_theme.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});
  @override State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  bool _submitted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KBNavBar(currentRoute: '/contact'),
      endDrawer: const KBDrawer(),
      body: SingleChildScrollView(
        child: Column(children: [
          _pageHeader('Contact Us', 'We would love to hear from you. Reach out for volunteering, partnerships, or general queries.'),

          SectionWrapper(
            child: Wrap(
              spacing: 48, runSpacing: 32, alignment: WrapAlignment.center,
              children: [
                // Contact Info
                SizedBox(width: 300, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const SectionTitle(title: 'Get In Touch', centerAlign: false),
                  _contactRow(Icons.email, 'Email', 'hello@kindbeing.org'),
                  const SizedBox(height: 16),
                  _contactRow(Icons.email_outlined, 'Students', 'students@kindbeing.org'),
                  const SizedBox(height: 16),
                  _contactRow(Icons.phone, 'Phone', '+91 98765 43210'),
                  const SizedBox(height: 16),
                  _contactRow(Icons.location_on, 'Address', '42, Seva Marg, South Extension\nNew Delhi – 110049, India'),
                  const SizedBox(height: 24),
                  const Text('Office Hours', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppTheme.textDark)),
                  const SizedBox(height: 6),
                  const Text('Mon – Fri: 10:00 AM – 6:00 PM\nSat: 10:00 AM – 2:00 PM', style: TextStyle(color: AppTheme.textLight, fontSize: 13, height: 1.6)),
                ])),

                // Form
                SizedBox(width: 400, child: _submitted
                  ? Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(color: const Color(0xFFF1F8E9), borderRadius: BorderRadius.circular(12)),
                      child: const Column(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.check_circle, color: AppTheme.primary, size: 48),
                        SizedBox(height: 16),
                        Text('Message Sent!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                        SizedBox(height: 8),
                        Text('Thank you for reaching out. We will get back to you within 48 hours.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textLight, height: 1.6)),
                      ]),
                    )
                  : Form(
                    key: _formKey,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Send Us a Message', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                      const SizedBox(height: 24),
                      _field('Your Name', _name, Icons.person),
                      const SizedBox(height: 16),
                      _field('Email Address', _email, Icons.email),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _message,
                        maxLines: 5,
                        decoration: _inputDec('Your Message', Icons.message),
                        validator: (v) => v == null || v.isEmpty ? 'Please enter a message' : null,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () { if (_formKey.currentState!.validate()) setState(() => _submitted = true); },
                          child: const Text('Send Message'),
                        ),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ),

          const KBFooter(),
        ]),
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl, IconData icon) {
    return TextFormField(
      controller: ctrl,
      decoration: _inputDec(label, icon),
      validator: (v) => v == null || v.isEmpty ? 'Required' : null,
    );
  }

  InputDecoration _inputDec(String label, IconData icon) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, size: 18, color: AppTheme.textLight),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFDDE6DD))),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFDDE6DD))),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppTheme.primary, width: 2)),
    filled: true, fillColor: Colors.white,
  );

  Widget _contactRow(IconData icon, String label, String value) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
          child: Icon(icon, size: 16, color: AppTheme.primary)),
      const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textLight, fontWeight: FontWeight.w600)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 13, color: AppTheme.textDark, height: 1.5)),
      ]),
    ]);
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
