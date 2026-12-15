import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/service_codes.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/approval_request.dart';

/// Request type icon, name and short details (dates, duration ...).
class ApprovalRequestInfo extends StatelessWidget {
  const ApprovalRequestInfo({super.key, required this.request});

  final ApprovalRequest request;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isEn = S.current.localeee == 'en';
    final iconSize = AppSizes.iconMd * 0.83;

    return Row(
      children: [
        /// Request type icon
        Container(
          width: AppSizes.homeIconTileSize,
          height: AppSizes.homeIconTileSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.colors.mint,
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
          ),
          child: _isExitPermission
              ? RotatedBox(
                  quarterTurns: 2,
                  child: SvgPicture.asset(
                    AssetRes.homeExitPermissionSmallIcon,
                    width: iconSize,
                    height: iconSize,
                  ),
                )
              : SvgPicture.asset(_iconPath, width: iconSize, height: iconSize),
        ),
        const Sizer(width: 12),

        /// Type + details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEn ? request.requestTypeEn : request.requestTypeAr,
                style: textTheme.bodySmall?.copyWith(
                  color: context.colors.textPrimary,
                  fontSize: AppSizes.iconXs,
                ),
              ),
              Text(
                isEn ? request.detailsEn : request.detailsAr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                  fontSize: AppSizes.fontSizeTiny,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  bool get _isExitPermission =>
      ServiceCode.fromCode(request.serviceCode) == ServiceCode.exitPermission;

  String get _iconPath {
    switch (ServiceCode.fromCode(request.serviceCode)) {
      case ServiceCode.leave:
      case ServiceCode.leaveReplace:
      case ServiceCode.leaveInterruptionRequest:
        return AssetRes.homeLeaveSmallIcon;
      case ServiceCode.attendanceUpdate:
        return AssetRes.homeFingerprintSmallIcon;
      default:
        return AssetRes.approvalsOvertimeIcon;
    }
  }
}
