import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/extensions/theme_extension.dart';

/// Look of a review button
enum ReviewActionStyle { approve, neutral, danger }

/// Rounded review button (approve / return for edit / reject).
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
          ColorRes.rejectedRed.withValues(alpha: 0.1),
          ColorRes.rejectedRed,
          ColorRes.rejectedRed,
        ),
    };
    final radius = BorderRadius.circular(AppSizes.actionButtonHeight / 2);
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
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: foreground,
                        fontSize: AppSizes.iconXs,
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
