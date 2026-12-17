import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';

/// Small rounded pill with a dot, e.g. "• Pending"
class RequestStatusPill extends StatelessWidget {
  final String label;
  final Color color;

  const RequestStatusPill(
      {super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10.5.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
          const Sizer(width: 4),
          Text(label, style: TextStyle(fontSize: 10.sp, color: color)),
        ],
      ),
    );
  }
}
