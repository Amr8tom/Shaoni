import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../generated/l10n.dart';

/// Green "continue ←" button, same style as the splash start button
class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.borderRadiusLg);
    final iconSize = AppSizes.iconSm;

    return Material(
      color: ColorRes.primary,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: SizedBox(
          height: AppSizes.splashButtonHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                S.current.continuee,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: ColorRes.white,
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.fontSizeSm,
                    ),
              ),
              const Sizer(width: 10),

              /// Arrow points forward in both languages
              Transform.flip(
                flipX: S.current.localeee == 'en',
                child: SvgPicture.asset(
                  AssetRes.splashStartArrowIcon,
                  width: iconSize,
                  height: iconSize,
                  colorFilter:
                      const ColorFilter.mode(ColorRes.white, BlendMode.srcIn),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
