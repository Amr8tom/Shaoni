import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/extensions/theme_extension.dart';

/// Look of a review button
enum ReviewActionStyle { approve, neutral, danger }

/// Review button (approve / return for edit / reject) in the app button style.
class ReviewActionPill extends StatelessWidget {
  const ReviewActionPill({
    super.key,
    required this.label,
    required this.iconPath,
    required this.style,
    required this.onTap,
  });

  final String label;
  final String iconPath;
  final ReviewActionStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Same colors as the app buttons in the design:
    // approve = solid green (login / submit button),
    // reject = light red tile with red text (profile logout),
    // neutral = white with a light border.
    final (background, border, foreground) = switch (style) {
      ReviewActionStyle.approve => (
          context.colors.primary,
          context.colors.primary,
          ColorRes.white,
        ),
      ReviewActionStyle.neutral => (
          context.colors.card,
          context.colors.border,
          context.colors.textSecondary,
        ),
      ReviewActionStyle.danger => (
          context.colors.logoutTile,
          context.colors.logoutTile,
          ColorRes.rejectedRed,
        ),
    };
    final radius = BorderRadius.circular(AppSizes.borderRadiusLg);
    final iconSize = AppSizes.iconSm;

    return Material(
      color: background,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: AppSizes.actionButtonHeight,
          padding: EdgeInsets.symmetric(horizontal: AppSizes.xs * 2),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                iconPath,
                width: iconSize,
                height: iconSize,
                colorFilter: ColorFilter.mode(foreground, BlendMode.srcIn),
              ),
              const Sizer(width: 6),

              /// shrink long labels (e.g. "Return for edit") instead of cutting
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: foreground,
                          fontSize: AppSizes.iconXs,
                          fontWeight: FontWeight.w500,
                        ),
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
