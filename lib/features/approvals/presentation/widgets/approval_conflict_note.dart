import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../generated/l10n.dart';

/// Light blue note at the bottom of the card (e.g. team conflict).
class ApprovalConflictNote extends StatelessWidget {
  const ApprovalConflictNote({super.key, required this.note});

  final String note;

  @override
  Widget build(BuildContext context) {
    final iconSize = AppSizes.iconMd * 0.83;

    return Container(
      height: AppSizes.approvalConflictHeight,
      padding: EdgeInsets.symmetric(horizontal: AppSizes.padding * 0.75),
      decoration: BoxDecoration(
        color: ColorRes.infoBlueLight,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            AssetRes.approvalsConflictIcon,
            width: iconSize,
            height: iconSize,
          ),
          const Sizer(width: 8),
          Expanded(
            child: Text(
              note,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.colors.textSecondary,
                    fontSize: AppSizes.iconXs * 0.83,
                  ),
            ),
          ),

          /// Arrow points to the end side in both languages
          Transform.flip(
            flipX: S.current.localeee == 'en',
            child: SvgPicture.asset(
              AssetRes.approvalsConflictChevron,
              width: iconSize,
              height: iconSize,
            ),
          ),
        ],
      ),
    );
  }
}
