import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/asset_resources.dart';
import '../../../core/constants/colors.dart';
import '../../../core/extensions/theme_extension.dart';
import '../../../features/approvals/presentation/controller/approvals_cubit.dart';
import '../../../features/navigation/presentation/controllers/navigation_cubit.dart';
import '../../../features/navigation/presentation/helpers/user_role.dart';
import '../../../generated/l10n.dart';
import 'nav_bar_item.dart';
import 'nav_bar_item_data.dart';

/// Floating white bottom bar with the 5 main tabs.
/// The order must match [NavigationState.screens].
class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.watch<NavigationCubit>().indx;
    final pendingCount = context.select(
      (ApprovalsCubit cubit) => cubit.state.pending.length,
    );

    final isManager = context.select(
      (NavigationCubit cubit) => cubit.state.user.isManager,
    );

    final items = [
      NavBarItemData(
        index: 0,
        label: S.current.home,
        iconPath: AssetRes.navHomeIcon,
      ),
      NavBarItemData(
        index: 1,
        label: S.current.services,
        iconPath: AssetRes.navServicesIcon,
      ),
      NavBarItemData(
        index: 2,
        label: S.current.myOrders,
        iconPath: AssetRes.navOrdersIcon,
      ),

      /// Approvals only for managers
      if (isManager)
        NavBarItemData(
          index: 3,
          label: S.current.approvalsTitle,
          iconPath: AssetRes.navApprovalsIcon,
          badgeCount: pendingCount,
        ),
      NavBarItemData(index: 4, label: S.current.profile),
    ];

    return Container(
      height: AppSizes.navBarHeight,
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusCard),
        border: Border.all(color: context.colors.border),
        boxShadow: [
          BoxShadow(
            color: ColorRes.textNavy.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          for (final item in items)
            NavBarItem(
              item: item,
              isActive: currentIndex == item.index,
              onTap: () =>
                  context.read<NavigationCubit>().changeIndex(item.index),
            ),
        ],
      ),
    );
  }
}
