import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../generated/l10n.dart';
import '../../controller/my_requests_cubit.dart' as requests;
import 'requests_status_tab.dart';

/// All / active / completed / drafts bar.
class RequestsStatusTabs extends StatelessWidget {
  const RequestsStatusTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<requests.MyRequestsCubit>();
    final selected = context.select(
      (requests.MyRequestsCubit cubit) => cubit.state.statusTab,
    );
    final draftsCount = context.select(
      (requests.MyRequestsCubit cubit) => cubit.state.draftsCount,
    );

    Widget tab(String title, requests.RequestsStatusTab value,
            {int count = 0}) =>
        RequestsStatusTab(
          title: title,
          count: count,
          isSelected: selected == value,
          onTap: () => cubit.selectStatusTab(value),
        );

    return Container(
      height: AppSizes.searchFieldHeight,
      padding: EdgeInsets.symmetric(horizontal: AppSizes.xs),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          tab(S.current.ordersTabAll, requests.RequestsStatusTab.all),
          tab(S.current.ordersTabActive, requests.RequestsStatusTab.active),
          tab(
            S.current.ordersTabCompleted,
            requests.RequestsStatusTab.completed,
          ),
          tab(
            S.current.ordersTabDrafts,
            requests.RequestsStatusTab.drafts,
            count: draftsCount,
          ),
        ],
      ),
    );
  }
}
