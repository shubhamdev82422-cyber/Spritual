import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

/// Namaste / Anjali Mudra style icon for header.
class NamasteIcon extends StatelessWidget {
  const NamasteIcon({super.key, this.size});

  final double? size;

  @override
  Widget build(BuildContext context) {
    final s = size ?? Responsive.iconSize(context, 44);
    return Container(
      width: s,
      height: s,
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.accent.withOpacity(0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        Icons.waving_hand_rounded,
        size: s * 0.5,
        color: AppColors.textOnPrimary,
      ),
    );
  }
}
