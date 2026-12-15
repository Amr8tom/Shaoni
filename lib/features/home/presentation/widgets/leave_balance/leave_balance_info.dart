import 'package:flutter/material.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../generated/l10n.dart';

/// Title + big remaining days number + used days line.
class LeaveBalanceInfo extends StatelessWidget {
  const LeaveBalanceInfo(
      {super.key, required this.remaining, required this.used});

  final int remaining;
  final int used;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Title
        Text(
          S.current.annualLeaveBalance,
          style: textTheme.bodyMedium?.copyWith(
            color: ColorRes.surfaceLight,
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.iconSm * 0.875,
          ),
        ),

        /// Remaining days
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              remaining.toString(),
              style: textTheme.displaySmall?.copyWith(
                color: ColorRes.surfaceLight,
                fontWeight: FontWeight.w700,
                fontSize: AppSizes.fontSizeLg * 2,
                height: 1.2,
              ),
            ),
            const Sizer(width: 6),
            Text(
              S.current.day,
              style: textTheme.bodyMedium?.copyWith(
                color: ColorRes.surfaceLight,
                fontWeight: FontWeight.w500,
                fontSize: AppSizes.iconSm * 0.875,
              ),
            ),
          ],
        ),

        /// Used days
        Text(
          '${S.current.homeUsed} $used',
          style: textTheme.bodySmall?.copyWith(
            color: ColorRes.surfaceLight,
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.iconXs,
          ),
        ),
      ],
    );
  }
}
