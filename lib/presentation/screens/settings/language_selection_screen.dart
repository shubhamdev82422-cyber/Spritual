import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/language_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/responsive.dart';
import '../../../l10n/app_localizations.dart';
import '../../bloc/localization/localization_bloc.dart';
import '../../bloc/localization/localization_event.dart';
import '../../bloc/localization/localization_state.dart';
import '../../widgets/settings/language_card.dart';

/// Language selection screen: grid of language cards.
/// Selecting a language updates [LocalizationBloc] and the entire app locale.
class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
          color: AppColors.textPrimary,
        ),
        title: Text(
          l10n.selectLanguage,
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<LocalizationBloc, LocalizationState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: Responsive.padding(context, all: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.chooseLanguageSubtitle,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: Responsive.height(context, 4)),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: Responsive.height(context, 2),
                      crossAxisSpacing: Responsive.width(context, 4),
                      childAspectRatio: 1.15,
                    ),
                    itemCount: AppLanguage.supported.length,
                    itemBuilder: (context, index) {
                      final lang = AppLanguage.supported[index];
                      final isSelected = state.localeCode == lang.localeCode;
                      return AppAnimations.fadeIn(
                        delay: Duration(milliseconds: 50 * index),
                        child: LanguageCard(
                          displayName: lang.displayName,
                          scriptCharacter: lang.scriptCharacter,
                          isSelected: isSelected,
                          onTap: () => _onLanguageSelected(
                            context,
                            lang.localeCode,
                            lang.displayName,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _onLanguageSelected(
    BuildContext context,
    String localeCode,
    String displayName,
  ) {
    context.read<LocalizationBloc>().add(LocalizationChanged(localeCode));
    if (context.mounted) {
      final l10n = AppLocalizations.of(context)!;
      AppSnackBar.showSuccess(
        context,
        l10n.languageChangedTo(displayName),
        duration: const Duration(seconds: 2),
      );
      Navigator.of(context).pop();
    }
  }
}
