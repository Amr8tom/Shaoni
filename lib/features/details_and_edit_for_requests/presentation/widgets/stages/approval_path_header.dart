import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../generated/l10n.dart';

/// "Approval path" title with "Approval 2 of 3" on the other side
class ApprovalPathHeader extends StatelessWidget {
  final int done;
  final int total;

  const ApprovalPathHeader(
      {super.key, required this.done, required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            S.current.approvalPath,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: ColorRes.textNavy,
            ),
          ),
        ),
        if (total > 0)
          Text(
            S.current.approvalStepOf(done, total),
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              color: ColorRes.primary,
            ),
          ),
      ],
    );
  }
}
