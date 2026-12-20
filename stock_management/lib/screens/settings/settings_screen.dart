import 'package:flutter/material.dart';

import '../../utils/app_theme.dart';
import '../../widgets/rounded_screen.dart';
import '../categories/categories_screen.dart';
import '../reports/reports_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(title: const Text('Settings')),
      body: RoundedScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _section('Profile & Subscription', [
              const ListTile(
                enabled: false,
                tileColor: AppColors.background,
                leading: Icon(Icons.person_outline),
                title: Text('My Profile'),
                subtitle: Text('Profile and subscriptions unavailable'),
              ),
            ]),
            const SizedBox(height: 16),
            _section('Language', [
              const ListTile(
                enabled: false,
                tileColor: AppColors.background,
                title: Text('ខ្មែរ'),
                subtitle: Text('Unavailable'),
              ),
              const SizedBox(height: 8),
              const ListTile(
                tileColor: AppColors.action,
                textColor: Colors.white,
                iconColor: Colors.white,
                title: Text('English'),
                trailing: Icon(Icons.check, semanticLabel: 'Current language'),
              ),
            ]),
            const SizedBox(height: 16),
            _section('Management', [
              ListTile(
                leading: const Icon(Icons.list_alt_outlined),
                title: const Text('Categories'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const CategoriesScreen(),
                  ),
                ),
              ),
              const ListTile(
                enabled: false,
                leading: Icon(Icons.location_on_outlined),
                title: Text('Locations'),
                subtitle: Text('Unavailable'),
              ),
            ]),
            const SizedBox(height: 16),
            _section('Data Management', [
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Export Data to CSV'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const ReportsScreen(exportOnly: true),
                  ),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> rows) => Card(
        margin: EdgeInsets.zero,
        color: AppColors.cardBg,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              for (final row in rows)
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Material(type: MaterialType.transparency, child: row),
                ),
            ],
          ),
        ),
      );
}
