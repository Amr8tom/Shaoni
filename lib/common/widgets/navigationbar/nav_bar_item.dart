import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/colors.dart';
import '../../../features/navigation/presentation/widgets/user_avatar.dart';
import '../sized_boxes/sizer.dart';
import 'nav_bar_badge.dart';
import 'nav_bar_item_data.dart';

/// Bottom bar tab: icon on a mint pill when active, label under it.
class NavBarItem extends StatelessWidget {
  const NavBarItem({
    super.key,
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  final NavBarItemData item;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color =
        isActive ? context.colors.primary : context.colors.textPrimary;
    final iconSize = AppSizes.iconMd * 0.83;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Icon (+ active pill and badge)
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  width: AppSizes.navActivePillWidth,
                  height: AppSizes.navActivePillHeight,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color:
                        isActive ? context.colors.mint : ColorRes.transparent,
                    borderRadius: BorderRadius.circular(
                      AppSizes.navActivePillHeight / 2,
                    ),
                  ),
                  child: item.iconPath == null
                      ? UserAvatar(size: iconSize)
                      : SvgPicture.asset(
                          item.iconPath!,
                          width: iconSize,
                          height: iconSize,
                          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                        ),
                ),
                if (item.badgeCount > 0)
                  PositionedDirectional(
                    top: -AppSizes.xs,
                    start: AppSizes.navActivePillWidth / 2 + AppSizes.xs,
                    child: NavBarBadge(count: item.badgeCount),
                  ),
              ],
            ),
            const Sizer(height: 4),

            /// Label
            Text(
              item.label,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isActive
                        ? context.colors.primary
                        : context.colors.textSecondary,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    fontSize: AppSizes.iconXs * 0.83,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
