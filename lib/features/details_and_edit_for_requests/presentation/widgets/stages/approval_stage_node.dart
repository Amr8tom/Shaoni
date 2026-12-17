import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../helpers/request_stages_builder.dart';

/// The circle on the approval path:
/// done = green with a check, rejected = red with an x,
/// current / upcoming = white with a grey border.
class ApprovalStageNode extends StatelessWidget {
  final StageStepState state;

  const ApprovalStageNode({super.key, required this.state});

  static double get size => 32.r;

  @override
  Widget build(BuildContext context) {
    final bool isDone = state == StageStepState.done;
    final bool isRejected = state == StageStepState.rejected;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDone
            ? ColorRes.primary
            : isRejected
                ? ColorRes.rejectedRed
                : ColorRes.white,
        border: isDone || isRejected
            ? null
            : Border.all(
                color: state == StageStepState.current
                    ? ColorRes.pendingOrange
                    : ColorRes.stageLine,
              ),
      ),
      child: isDone
          ? SvgPicture.asset(AssetRes.stageDoneIcon, width: 16.r, height: 16.r)
          : isRejected
              ? Icon(Icons.close_rounded, color: ColorRes.white, size: 16.r)
              : null,
    );
  }
}
