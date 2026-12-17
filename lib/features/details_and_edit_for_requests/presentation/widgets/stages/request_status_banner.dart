import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import 'request_status_pill.dart';

/// Current status of the request: icon, status name,
/// "number · request type" and a small state pill.
class RequestStatusBanner extends StatelessWidget {
  final String statusName;
  final String subtitle;
  final String pillLabel;
  final Color color;

  const RequestStatusBanner({
    super.key,
    required this.statusName,
    required this.subtitle,
    required this.pillLabel,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 13.h),
      decoration: BoxDecoration(
        color: ColorRes.surfaceLight,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
        border: Border.all(color: ColorRes.borderLight),
      ),
      child: Row(
        children: [
          /// status icon
          Container(
            width: 32.r,
            height: 32.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
            ),
            child: SvgPicture.asset(
              AssetRes.stagePendingIcon,
              width: 20.r,
              height: 20.r,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
          ),
          const Sizer(width: 10),

          /// status name + number / type
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  statusName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.sp, color: ColorRes.textNavy),
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: ColorRes.textNavy.withValues(alpha: 0.6),
                    ),
                  ),
              ],
            ),
          ),
          const Sizer(width: 8),
          RequestStatusPill(label: pillLabel, color: color),
        ],
      ),
    );
  }
}
