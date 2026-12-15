import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../generated/l10n.dart';
import '../../../../details_and_edit_for_requests/domain/entities/request_with_stage.dart';
import '../../../../details_and_edit_for_requests/presentation/controller/my_requests_cubit.dart';
import '../../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../common/home_section_header.dart';
import '../../../../details_and_edit_for_requests/presentation/helpers/request_details_navigator.dart';
import '../../../../details_and_edit_for_requests/presentation/widgets/request_row/request_row.dart';

/// "Latest requests": the newest employee requests with a divider between them.
class LatestRequestsSection extends StatelessWidget {
  const LatestRequestsSection({super.key});

  static const int _maxRows = 3;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// Title + show all (opens my requests tab)
        HomeSectionHeader(
          title: S.current.homeLatestRequests,
          onShowAll: () => context.read<NavigationCubit>().changeIndex(2),
        ),
        const Sizer(height: 8),

        BlocBuilder<MyRequestsCubit, MyRequestsState>(
          buildWhen: (previous, current) =>
              previous.itemsUser != current.itemsUser ||
              previous.status != current.status,
          builder: (context, state) {
            final isLoading = state.status.isLoading;
            final requests = isLoading
                ? List.filled(
                    _maxRows,
                    RequestWithStage(
                      odooStageId: 1,
                      requesterFullName: '',
                      managerFullName: '',
                    ),
                  )
                : state.itemsUser
                    .where((r) => r.request?.requestNumber != null)
                    .take(_maxRows)
                    .toList();

            if (requests.isEmpty) return const _NoRequests();

            return Skeletonizer(
              enabled: isLoading,
              child: Column(
                children: [
                  for (final item in requests) ...[
                    RequestRow(
                      item: item,
                      onTap: () => RequestDetailsNavigator.openEmployeeRequest(
                        context,
                        item,
                      ),
                    ),
                    Divider(height: 1, color: context.colors.border),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Small message when the employee has no requests yet.
class _NoRequests extends StatelessWidget {
  const _NoRequests();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSizes.padding * 1.5),
      child: Text(
        S.current.homeNoRequests,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: context.colors.textHint,
              fontSize: AppSizes.iconXs,
            ),
      ),
    );
  }
}
