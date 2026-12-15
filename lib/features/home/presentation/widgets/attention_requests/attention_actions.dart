import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../generated/l10n.dart';

/// Approve (green check) + reject (x) buttons. UI only for now.
class ApproveRejectActions extends StatelessWidget {
  const ApproveRejectActions({
    super.key,
    this.onApprove,
    this.onReject,
  });

  final VoidCallback? onApprove;
  final VoidCallback? onReject;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        /// Approve
        GestureDetector(
          onTap: onApprove,
          child: Container(
            width: AppSizes.homeIconTileSize * 0.85,
            height: AppSizes.homeIconTileSize * 0.85,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ColorRes.successLight,
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
            ),
            child: SvgPicture.asset(
              AssetRes.homeCheckIcon,
              width: AppSizes.iconMd * 0.83,
              height: AppSizes.iconMd * 0.83,
            ),
          ),
        ),
        const Sizer(width: 14),

        /// Reject
        GestureDetector(
          onTap: onReject,
          child: SvgPicture.asset(
            AssetRes.homeCloseIcon,
            width: AppSizes.iconMd * 0.83,
            height: AppSizes.iconMd * 0.83,
          ),
        ),
        const Sizer(width: 4),
      ],
    );
  }
}

/// White "edit" button for requests that were returned. UI only for now.
class EditRequestAction extends StatelessWidget {
  const EditRequestAction({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSizes.homeIconTileSize * 0.85,
        padding: EdgeInsets.symmetric(horizontal: AppSizes.padding),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
          border: Border.all(color: context.colors.border),
          boxShadow: [
            BoxShadow(
              color: ColorRes.realBlack.withValues(alpha: 0.1),
              blurRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          S.current.homeEdit,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: context.colors.textSecondary,
                fontSize: AppSizes.iconXs * 0.83,
              ),
        ),
      ),
    );
  }
}
