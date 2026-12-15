import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/approval_request.dart';

/// Employee initials, name, department and how long the request is waiting.
class ApprovalEmployeeHeader extends StatelessWidget {
  const ApprovalEmployeeHeader({super.key, required this.request});

  final ApprovalRequest request;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isEn = S.current.localeee == 'en';
    final greyColor = context.colors.textSecondary;

    return Row(
      children: [
        /// Initials circle (always from the English name, like the design)
        Container(
          width: AppSizes.approvalAvatarSize,
          height: AppSizes.approvalAvatarSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.colors.surface,
            shape: BoxShape.circle,
          ),
          child: Text(
            _initials(request.employeeNameEn),
            style: textTheme.titleMedium?.copyWith(
              color: greyColor,
              fontWeight: FontWeight.w500,
              fontSize: AppSizes.fontSizeSm,
            ),
          ),
        ),
        const Sizer(width: 12),

        /// Name + department
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEn ? request.employeeNameEn : request.employeeNameAr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.iconSm * 0.875,
                ),
              ),
              Text(
                isEn ? request.departmentEn : request.departmentAr,
                style: textTheme.bodySmall?.copyWith(
                  color: greyColor,
                  fontSize: AppSizes.iconXs * 0.83,
                ),
              ),
            ],
          ),
        ),

        /// Waiting time
        SvgPicture.asset(
          AssetRes.approvalsClockIcon,
          width: AppSizes.iconSm,
          height: AppSizes.iconSm,
        ),
        const Sizer(width: 4),
        Text(
          _waitingText(),
          style: textTheme.bodySmall?.copyWith(
            color: greyColor,
            fontSize: AppSizes.iconXs * 0.83,
          ),
        ),
      ],
    );
  }

  String _waitingText() {
    final waiting = request.waitingFor;
    return waiting.inDays > 0
        ? S.current.approvalsWaitingDays(waiting.inDays)
        : S.current.approvalsWaitingHours(waiting.inHours);
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '';
    final last = parts.length > 1 ? parts.last[0] : '';
    return (parts.first[0] + last).toUpperCase();
  }
}
