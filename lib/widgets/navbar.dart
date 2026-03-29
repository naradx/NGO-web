import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class KBNavBar extends StatelessWidget implements PreferredSizeWidget {
  final String currentRoute;
  const KBNavBar({super.key, required this.currentRoute});

  static const List<Map<String, String>> navItems = [
    {'label': 'Home', 'route': '/'},
    {'label': 'About Us', 'route': '/about'},
    {'label': 'Our Work', 'route': '/our-work'},
    {'label': 'Get Involved', 'route': '/get-involved'},
    {'label': 'Students', 'route': '/students'},
    {'label': 'Contact', 'route': '/contact'},
  ];

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      shadowColor: Colors.black12,
      title: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.volunteer_activism, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          const Text('Kind Being', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: AppTheme.textDark)),
        ],
      ),
      actions: isMobile
          ? [Builder(builder: (ctx) => IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(ctx).openEndDrawer()))]
          : [
              ...navItems.map((item) => _NavItem(
                label: item['label']!,
                route: item['route']!,
                isActive: currentRoute == item['route'],
              )),
              const SizedBox(width: 16),
            ],
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label, route;
  final bool isActive;
  const _NavItem({required this.label, required this.route, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.pushNamed(context, route),
      style: TextButton.styleFrom(
        foregroundColor: isActive ? AppTheme.primary : AppTheme.textDark,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: TextStyle(fontWeight: isActive ? FontWeight.w700 : FontWeight.w500, fontSize: 14)),
          if (isActive) Container(margin: const EdgeInsets.only(top: 2), height: 2, width: 20, decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(2))),
        ],
      ),
    );
  }
}

class KBDrawer extends StatelessWidget {
  const KBDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: AppTheme.primary),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
              Icon(Icons.volunteer_activism, color: Colors.white, size: 36),
              SizedBox(height: 8),
              Text('Kind Being NGO', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              Text('Compassion in Action', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ]),
          ),
          ...KBNavBar.navItems.map((item) => ListTile(
            title: Text(item['label']!),
            onTap: () { Navigator.pop(context); Navigator.pushNamed(context, item['route']!); },
          )),
        ],
      ),
    );
  }
}
