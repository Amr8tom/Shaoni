import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/colors.dart';
import '../models/onboarding_model.dart';

/// One onboarding page: illustration on a soft mint panel,
/// gold line (like the splash), title and description.
class OnboardingPageWidget extends StatelessWidget {
  final OnboardingModel page;

  const OnboardingPageWidget({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
      child: Column(
        children: [
          /// Illustration
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSizes.padding * 1.5),
              decoration: BoxDecoration(
                color: ColorRes.mintLight,
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusXXLg),
              ),
              child: Image.asset(page.imagePath, fit: BoxFit.contain),
            ),
          ),
          const Sizer(height: 28),

          /// Gold line
          Container(
            width: AppSizes.splashDividerWidth,
            height: AppSizes.splashDividerHeight,
            decoration: BoxDecoration(
              color: ColorRes.iconBorderPrimary,
              borderRadius: BorderRadius.circular(AppSizes.splashDividerHeight),
            ),
          ),
          const Sizer(height: 16),

          /// Title
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              color: ColorRes.textNavy,
              fontWeight: FontWeight.w700,
              fontSize: 22.sp,
              overflow: TextOverflow.visible,
            ),
          ),
          const Sizer(height: 12),

          /// Description: full text on as many lines as needed
          /// (the app text style has an ellipsis, so turn it off here)
          Text(
            page.description,
            textAlign: TextAlign.center,
            softWrap: true,
            style: textTheme.bodyMedium?.copyWith(
              color: ColorRes.textNavy.withValues(alpha: 0.6),
              fontSize: 14.sp,
              height: 1.7,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}
