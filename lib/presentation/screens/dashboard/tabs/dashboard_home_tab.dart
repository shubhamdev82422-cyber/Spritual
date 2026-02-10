import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../bloc/auth/auth_bloc.dart';
import '../../../bloc/auth/auth_state.dart';
import '../../../widgets/dashboard/deity_chip.dart';
import '../../../widgets/dashboard/namaste_icon.dart';

/// Home tab: Hindu greeting, slogan, search, Recite Now CTA, Mantras By Deities.
/// All strings from [AppLocalizations] for all 8 languages.
/// Deity images from [AppAssets.godImagesForHome].
class DashboardHomeTab extends StatelessWidget {
  const DashboardHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: Responsive.padding(context, all: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context),
                    SizedBox(height: Responsive.height(context, 2)),
                    _buildSearchBar(context),
                    SizedBox(height: Responsive.height(context, 3)),
                    _buildReciteNowCard(context),
                    SizedBox(height: Responsive.height(context, 4)),
                    _buildMantrasByDeities(context),
                    SizedBox(height: Responsive.height(context, 4)),
                    _buildHowMantraHelps(context),
                    SizedBox(height: Responsive.height(context, 4)),
                    _buildHinduGreeting(context),
                    SizedBox(height: Responsive.height(context, 2)),
                    _buildFooter(context),
                    SizedBox(height: Responsive.height(context, 2)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppAnimations.fadeIn(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    final name = state is AuthAuthenticated
                        ? (state.user.name ?? state.user.email)
                        : '';
                    final displayName =
                        name.isNotEmpty ? name.split('@').first : '';
                    final greeting = l10n.homeWelcomeUser(
                      l10n.homeGreeting,
                      displayName.isEmpty ? '' : displayName,
                    );
                    return Text(
                      displayName.isEmpty ? l10n.homeGreeting : greeting,
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
                SizedBox(height: Responsive.height(context, 0.5)),
                Text(
                  l10n.mainSlogan,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const NamasteIcon(),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return AppAnimations.fadeIn(
      delay: const Duration(milliseconds: 100),
      child: Container(
        padding: Responsive.padding(context, horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.search_rounded,
              size: Responsive.iconSize(context, 22),
              color: AppColors.textTertiary,
            ),
            SizedBox(width: Responsive.width(context, 2)),
            Text(
              AppLocalizations.of(context)!.searchMantrasPlaceholder,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReciteNowCard(BuildContext context) {
    return AppAnimations.fadeIn(
      delay: const Duration(milliseconds: 200),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: double.infinity,
                padding: Responsive.padding(context, vertical: 24),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Text(
                  AppLocalizations.of(context)!.reciteNow,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headlineSmall.copyWith(
                    color: AppColors.textOnPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: Responsive.height(context, 1)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _dot(true),
              SizedBox(width: Responsive.width(context, 2)),
              _dot(false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dot(bool active) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? AppColors.primary : AppColors.primary.withOpacity(0.3),
      ),
    );
  }

  Widget _buildMantrasByDeities(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final deityNames = [
      l10n.deityShiva,
      l10n.deityBrahma,
      l10n.deityLakshmi,
      l10n.deityGanesh,
      l10n.deityHanuman,
      l10n.deitySaraswati,
    ];
    return AppAnimations.fadeIn(
      delay: const Duration(milliseconds: 300),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.mantrasByDeities,
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: Responsive.height(context, 2)),
          SizedBox(
            height: Responsive.height(context, 20),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: deityNames.length,
              itemBuilder: (context, index) {
                return DeityChip(
                  name: deityNames[index],
                  imagePath: AppAssets.godImagesForHome[index],
                  onTap: () {},
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHowMantraHelps(BuildContext context) {
    return AppAnimations.fadeIn(
      delay: const Duration(milliseconds: 350),
      child: Container(
        width: double.infinity,
        padding: Responsive.padding(context, all: 18),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant.withOpacity(0.5),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.25),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.howMantraHelpsTitle,
              style: AppTextStyles.titleSmall.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: Responsive.height(context, 1)),
            Text(
              AppLocalizations.of(context)!.howMantraHelpsBody,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHinduGreeting(BuildContext context) {
    return AppAnimations.fadeIn(
      delay: const Duration(milliseconds: 400),
      child: Container(
        width: double.infinity,
        padding: Responsive.padding(context, all: 20),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant.withOpacity(0.6),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Text(
          AppLocalizations.of(context)!.homeGreeting,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 28),
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return AppAnimations.fadeIn(
      delay: const Duration(milliseconds: 500),
      child: Center(
        child: Text(
          AppLocalizations.of(context)!.craftedInBharat,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
