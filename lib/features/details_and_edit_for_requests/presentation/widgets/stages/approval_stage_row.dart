import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/colors.dart';
import '../../helpers/request_stages_builder.dart';
import 'approval_stage_node.dart';

/// One step of the approval path: circle + line on the side,
/// stage name and "who · when" next to it.
class ApprovalStageRow extends StatelessWidget {
  final StageStep step;
  final bool isLast;

  const ApprovalStageRow({super.key, required this.step, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final bool isUpcoming = step.state == StageStepState.upcoming;
    final Color titleColor = step.state == StageStepState.rejected
        ? ColorRes.rejectedRed
        : isUpcoming
            ? ColorRes.textNavy.withValues(alpha: 0.6)
            : ColorRes.textNavy;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// circle + line to the next step
          SizedBox(
            width: ApprovalStageNode.size,
            child: Column(
              children: [
                ApprovalStageNode(state: step.state),
                if (!isLast)
                  Expanded(
                    child: Container(width: 1, color: ColorRes.stageLine),
                  ),
              ],
            ),
          ),
          const Sizer(width: 12),

          /// stage name + who / when
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 2.h, bottom: isLast ? 0 : 36.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: titleColor,
                      fontWeight: step.state == StageStepState.current
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                  if (step.subtitle != null) ...[
                    const Sizer(height: 2),
                    Text(
                      step.subtitle!,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: ColorRes.textNavy.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
