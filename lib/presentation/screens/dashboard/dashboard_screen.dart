import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import 'tabs/dashboard_explore_tab.dart';
import 'tabs/dashboard_home_tab.dart';
import 'tabs/dashboard_mantras_tab.dart';
import 'tabs/dashboard_settings_tab.dart';

/// Dashboard shell with convex bottom navigation and tab content.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  static const _tabs = [
    DashboardHomeTab(),
    DashboardExploreTab(),
    DashboardMantrasTab(),
    DashboardSettingsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Container(
        color: AppColors.background,
        child: IndexedStack(
          index: _currentIndex,
          children: _tabs,
        ),
      ),
      bottomNavigationBar: ConvexAppBar(
        key: ValueKey<int>(_currentIndex),
        items: [
          TabItem(icon: Icons.home_rounded, title: l10n.home),
          TabItem(icon: Icons.explore_rounded, title: l10n.explore),
          TabItem(icon: Icons.self_improvement_rounded, title: l10n.mantras),
          TabItem(icon: Icons.settings_rounded, title: l10n.settings),
        ],
        initialActiveIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        color: AppColors.textSecondary,
        activeColor: AppColors.primary,
        backgroundColor: AppColors.surfaceVariant,
      ),
    );
  }
}
