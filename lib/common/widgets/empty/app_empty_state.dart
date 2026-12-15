import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../sized_boxes/sizer.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/asset_resources.dart';

/// Empty list message: mint icon tile, title and subtitle.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    this.iconPath = AssetRes.approvalsEmptyIcon,
  });

  final String title;
  final String subtitle;
  final String iconPath;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(top: AppSizes.containerLarge),
      child: Column(
        children: [
          Container(
            width: AppSizes.emptyStateIconSize,
            height: AppSizes.emptyStateIconSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.colors.mint,
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusCard),
            ),
            child: SvgPicture.asset(
              iconPath,
              width: AppSizes.iconMd,
              height: AppSizes.iconMd,
            ),
          ),
          const Sizer(height: 15),
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              color: context.colors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: AppSizes.fontSizeSm,
            ),
          ),
          const Sizer(height: 4),
          Text(
            subtitle,
            style: textTheme.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
              fontSize: AppSizes.iconSm * 0.875,
            ),
          ),
        ],
      ),
    );
  }
}
