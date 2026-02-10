import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

/// Single deity chip for "Mantras By Deities" horizontal list.
/// Uses a circular image from [imagePath] (asset) and [name] below.
class DeityChip extends StatelessWidget {
  const DeityChip({
    super.key,
    required this.name,
    required this.imagePath,
    this.onTap,
  });

  final String name;
  final String imagePath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final size = Responsive.width(context, 20);
    return Padding(
      padding: EdgeInsets.only(right: Responsive.width(context, 3)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(size / 2 + 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.4),
                    width: 1.5,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadowLight,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    width: size,
                    height: size,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.surfaceVariant,
                      child: Icon(
                        Icons.image_not_supported_rounded,
                        size: size * 0.4,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: Responsive.height(context, 0.8)),
              SizedBox(
                width: Responsive.width(context, 22),
                child: Text(
                  name,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 12),
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
