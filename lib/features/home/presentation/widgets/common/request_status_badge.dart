import 'package:flutter/material.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';

/// Rounded status pill: colored dot + status name on a light tint of the color.
class RequestStatusBadge extends StatelessWidget {
  const RequestStatusBadge({
    super.key,
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.sm,
        vertical: AppSizes.xs * 0.5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Status dot
          Container(
            width: AppSizes.xs * 1.75,
            height: AppSizes.xs * 1.75,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const Sizer(width: 4),

          /// Status name
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: color,
                  fontSize: AppSizes.iconXs * 0.83,
                ),
          ),
        ],
      ),
    );
  }
}
