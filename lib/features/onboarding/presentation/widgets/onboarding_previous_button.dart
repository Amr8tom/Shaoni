import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/colors.dart';
import '../../../../generated/l10n.dart';

/// White "previous" button with a light border
class OnboardingPreviousButton extends StatelessWidget {
  const OnboardingPreviousButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.borderRadiusLg);

    return Material(
      color: ColorRes.white,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: AppSizes.splashButtonHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: ColorRes.borderLight),
          ),
          child: Text(
            S.current.previous,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: ColorRes.textNavy.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.fontSizeSm,
                ),
          ),
        ),
      ),
    );
  }
}
