import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/asset_resources.dart';
import '../../../core/extensions/theme_extension.dart';

/// Square back button used by [DHeaderAppBar] on inner screens.
class AppBarBackButton extends StatelessWidget {
  const AppBarBackButton({super.key, this.onTap});

  /// Defaults to closing the screen
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.borderRadiusMd);
    final iconSize = AppSizes.iconMd * 0.83;

    return Material(
      color: context.colors.card,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap ?? () => Navigator.of(context).maybePop(),
        child: Container(
          width: AppSizes.appBarBackButtonSize,
          height: AppSizes.appBarBackButtonSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: context.colors.border),
          ),

          /// Exported pointing right, turned like the design
          child: RotatedBox(
            quarterTurns: 2,
            child: SvgPicture.asset(
              AssetRes.appBarBackIcon,
              width: iconSize,
              height: iconSize,
              colorFilter: ColorFilter.mode(
                context.colors.textPrimary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
