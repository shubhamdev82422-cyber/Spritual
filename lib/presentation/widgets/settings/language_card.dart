import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

/// Single language option card with script character background.
class LanguageCard extends StatelessWidget {
  const LanguageCard({
    super.key,
    required this.displayName,
    required this.scriptCharacter,
    required this.isSelected,
    required this.onTap,
  });

  final String displayName;
  final String scriptCharacter;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: Responsive.padding(context, all: 16),
          decoration: BoxDecoration(
            color: AppColors.surfaceVariant.withOpacity(0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.borderLight,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowLight,
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Faded script character in background
              Center(
                child: Opacity(
                  opacity: 0.12,
                  child: Text(
                    scriptCharacter,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 48),
                      fontWeight: FontWeight.w300,
                      color: AppColors.textPrimary,
                      height: 1,
                    ),
                  ),
                ),
              ),
              // Language name at top-left
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    displayName,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 15),
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              if (isSelected)
                Positioned(
                  top: 4,
                  right: 4,
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: Responsive.iconSize(context, 22),
                    color: AppColors.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
