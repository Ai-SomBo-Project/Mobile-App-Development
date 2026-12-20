import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../utils/app_theme.dart';
import 'dashboard/dashboard_screen.dart';
import 'movements/movements_screen.dart';
import 'products/products_screen.dart';
import 'reports/reports_screen.dart';
import 'settings/settings_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _tabs = PersistentTabController();

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      screenTransitionAnimation: const ScreenTransitionAnimation.none(),
      controller: _tabs,
      tabs: [
        _tab(
          'Dashboard',
          Icons.dashboard,
          DashboardScreen(
            openProducts: () => _tabs.jumpToTab(1),
            openMovements: () => _tabs.jumpToTab(2),
          ),
        ),
        _tab('Products', Icons.inventory_2, const ProductsScreen()),
        _tab('IN/OUT', Icons.swap_horiz, const MovementsScreen()),
        _tab('Reports', Icons.bar_chart, const ReportsScreen()),
        _tab('Settings', Icons.settings, const SettingsScreen()),
      ],
      navBarBuilder: (config) => Style1BottomNavBar(navBarConfig: config),
    );
  }

  PersistentTabConfig _tab(String title, IconData icon, Widget screen) {
    return PersistentTabConfig(
      screen: screen,
      item: ItemConfig(
        icon: Icon(icon),
        title: title,
        activeForegroundColor: AppColors.primary,
        inactiveForegroundColor: AppColors.textDark,
      ),
    );
  }
}
