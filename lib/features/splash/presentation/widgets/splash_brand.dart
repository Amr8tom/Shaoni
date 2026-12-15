import 'package:flutter/material.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../generated/l10n.dart';

/// Muslim World League logo, gold line, app name and tagline.
class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(AssetRes.splashMwlLogo, width: AppSizes.splashLogoWidth),
        const Sizer(height: 20),

        /// Gold line
        Container(
          width: AppSizes.splashDividerWidth,
          height: AppSizes.splashDividerHeight,
          decoration: BoxDecoration(
            color: ColorRes.iconBorderPrimary,
            borderRadius: BorderRadius.circular(AppSizes.splashDividerHeight),
          ),
        ),

        /// App name
        Text(
          S.current.homeTitle,
          style: textTheme.headlineLarge?.copyWith(
            color: ColorRes.primary,
            fontWeight: FontWeight.w700,
            fontSize: AppSizes.fontSizeXLg * 1.14,
          ),
        ),
        const Sizer(height: 4),

        /// Tagline
        Text(
          S.current.splashTagline,
          style: textTheme.bodyLarge?.copyWith(
            color: ColorRes.textHint,
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.fontSizeSm * 0.94,
          ),
        ),
      ],
    );
  }
}
