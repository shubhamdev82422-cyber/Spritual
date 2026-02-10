import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';

/// Placeholder Explore tab.
class DashboardExploreTab extends StatelessWidget {
  const DashboardExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: Center(
        child: Padding(
          padding: Responsive.padding(context, all: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.explore_rounded,
                size: Responsive.iconSize(context, 64),
                color: AppColors.primary.withOpacity(0.7),
              ),
              SizedBox(height: Responsive.height(context, 3)),
              Text(
                'Explore',
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: Responsive.height(context, 1)),
              Text(
                'Discover mantras and spiritual paths',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
