import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/extensions/theme_extension.dart';

/// 40px rounded square with the setting icon.
/// [keepIconColor] keeps the svg colors (e.g. the red logout icon).
class SettingsIconTile extends StatelessWidget {
  const SettingsIconTile({
    super.key,
    required this.iconPath,
    this.backgroundColor,
    this.keepIconColor = false,
  });

  final String iconPath;
  final Color? backgroundColor;
  final bool keepIconColor;

  @override
  Widget build(BuildContext context) {
    final iconSize = AppSizes.iconMd * 0.83;

    return Container(
      width: AppSizes.homeIconTileSize,
      height: AppSizes.homeIconTileSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.mint,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
      ),
      child: SvgPicture.asset(
        iconPath,
        width: iconSize,
        height: iconSize,
        colorFilter: keepIconColor
            ? null
            : ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
      ),
    );
  }
}
