import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/colors.dart';
import '../../../core/extensions/theme_extension.dart';

/// Icon button used inside [DHeaderAppBar] (notifications, search, filter ...).
class AppBarIconButton extends StatelessWidget {
  const AppBarIconButton({
    super.key,
    required this.iconPath,
    required this.onTap,
    this.showDot = false,
    this.iconColor,
  });

  final String iconPath;
  final VoidCallback onTap;
  final bool showDot;

  /// Defaults to the theme text color
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          SvgPicture.asset(
            iconPath,
            width: AppSizes.iconMd,
            height: AppSizes.iconMd,
            colorFilter: ColorFilter.mode(
              iconColor ?? context.colors.textPrimary,
              BlendMode.srcIn,
            ),
          ),

          /// Small red dot (unread notifications)
          if (showDot)
            PositionedDirectional(
              top: -1,
              end: -1,
              child: Container(
                width: AppSizes.xs * 1.75,
                height: AppSizes.xs * 1.75,
                decoration: const BoxDecoration(
                  color: ColorRes.rejectedRed,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
