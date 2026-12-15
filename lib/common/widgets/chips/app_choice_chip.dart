import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/colors.dart';
import '../sized_boxes/sizer.dart';

/// Rounded choice chip (services categories, approvals tabs ...).
/// Mint with green border when selected, optional small count badge.
class AppChoiceChip extends StatelessWidget {
  const AppChoiceChip({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.count,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: AppSizes.chipHeight,
        padding: EdgeInsets.symmetric(horizontal: AppSizes.padding),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? context.colors.mint : context.colors.card,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusXLg),
          border: Border.all(
            color: isSelected ? context.colors.primary : context.colors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Optional count badge
            if (count != null) ...[
              Container(
                width: AppSizes.iconSm * 0.94,
                height: AppSizes.iconSm * 0.94,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? context.colors.primary
                      : context.colors.textHint,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  count.toString(),
                  style: textTheme.bodySmall?.copyWith(
                    color: ColorRes.white,
                    fontWeight: FontWeight.w500,
                    fontSize: AppSizes.fontSizeTiny * 1.25,
                    height: 1,
                  ),
                ),
              ),
              const Sizer(width: 5),
            ],

            /// Title
            Text(
              title,
              style: textTheme.bodySmall?.copyWith(
                color: isSelected
                    ? context.colors.primary
                    : context.colors.textSecondary,
                fontWeight: FontWeight.w500,
                fontSize: AppSizes.iconXs,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
