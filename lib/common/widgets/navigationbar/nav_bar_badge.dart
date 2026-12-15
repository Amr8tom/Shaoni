import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/colors.dart';

/// Small red circle with a count (e.g. pending approvals).
class NavBarBadge extends StatelessWidget {
  const NavBarBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minWidth: AppSizes.iconXs,
        minHeight: AppSizes.iconXs,
      ),
      padding: EdgeInsets.symmetric(horizontal: AppSizes.xs * 0.5),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: ColorRes.rejectedRed,
        borderRadius: BorderRadius.circular(AppSizes.iconXs),
        border: Border.all(color: ColorRes.white),
      ),
      child: Text(
        count.toString(),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: ColorRes.white,
              fontSize: AppSizes.fontSizeTiny,
              height: 1.2,
            ),
      ),
    );
  }
}
