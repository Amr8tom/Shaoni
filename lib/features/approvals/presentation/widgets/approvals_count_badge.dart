import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_sizes.dart';
import '../controller/approvals_cubit.dart';

/// Mint square with the pending approvals count (approvals app bar action).
class ApprovalsCountBadge extends StatelessWidget {
  const ApprovalsCountBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select(
      (ApprovalsCubit cubit) => cubit.state.pending.length,
    );

    return Container(
      width: AppSizes.appBarBadgeSize,
      height: AppSizes.appBarBadgeSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.colors.mint,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
      ),
      child: Text(
        count.toString(),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: context.colors.primary,
              fontWeight: FontWeight.w500,
              fontSize: AppSizes.iconSm * 0.875,
            ),
      ),
    );
  }
}
