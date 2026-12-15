import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../generated/l10n.dart';
import 'home_count_badge.dart';

/// Section title used on home, with an optional count badge or "show all" link.
class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({
    super.key,
    required this.title,
    this.count,
    this.onShowAll,
  });

  final String title;
  final int? count;
  final VoidCallback? onShowAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// Section title
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: context.colors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: AppSizes.fontSizeSm,
              ),
        ),
        const Spacer(),

        /// Count badge or "show all" link
        if (count != null)
          HomeCountBadge(count: count!)
        else if (onShowAll != null)
          GestureDetector(
            onTap: onShowAll,
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                Text(
                  S.current.homeShowAll,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.colors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: AppSizes.iconXs,
                      ),
                ),
                const Sizer(width: 6),

                /// Arrow points to the end side in both languages
                Transform.flip(
                  flipX: S.current.localeee == 'en',
                  child: SvgPicture.asset(
                    AssetRes.homeShowAllIcon,
                    width: AppSizes.iconMd * 0.83,
                    height: AppSizes.iconMd * 0.83,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
