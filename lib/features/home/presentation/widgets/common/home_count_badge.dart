import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';

import '../../../../../core/constants/app_sizes.dart';

/// Small round badge with a number (e.g. how many requests need attention).
class HomeCountBadge extends StatelessWidget {
  const HomeCountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minWidth: AppSizes.iconMd,
        minHeight: AppSizes.iconMd,
      ),
      padding: EdgeInsets.symmetric(horizontal: AppSizes.xs * 1.5),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.colors.mint,
        borderRadius: BorderRadius.circular(AppSizes.iconMd),
      ),
      child: Text(
        count.toString(),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: context.colors.primary,
              fontWeight: FontWeight.w600,
              fontSize: AppSizes.iconXs,
            ),
      ),
    );
  }
}
