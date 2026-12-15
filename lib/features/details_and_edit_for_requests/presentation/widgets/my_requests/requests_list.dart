import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../common/widgets/empty/app_empty_state.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../generated/l10n.dart';
import '../../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../../../domain/entities/request_with_stage.dart';
import '../../controller/my_requests_cubit.dart';
import '../../helpers/request_details_navigator.dart';
import '../request_row/request_row.dart';

/// Requests of the selected source / tab / search, with a skeleton while
/// loading, pull to refresh and the next page when scrolled to the end.
class RequestsList extends StatelessWidget {
  const RequestsList({super.key});

  static const double _loadMoreOffset = 160;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyRequestsCubit>();
    final state = context.watch<MyRequestsCubit>().state;
    final user = context.select((NavigationCubit cubit) => cubit.state.user);
    final employeeId = user?.employeeId ?? 1;
    final userId = user?.id ?? 1;

    final isLoading = state.status.isLoading && state.sourceItems.isEmpty;
    final items = isLoading ? _skeletonItems : state.visibleItems;

    return RefreshIndicator(
      color: context.colors.primary,
      onRefresh: () =>
          cubit.refreshSource(employeeId: employeeId, userId: userId),
      child: NotificationListener<ScrollNotification>(
        /// Next page when we are near the end
        onNotification: (notification) {
          final metrics = notification.metrics;
          if (metrics.pixels >= metrics.maxScrollExtent - _loadMoreOffset) {
            cubit.loadMore(employeeId: employeeId, userId: userId);
          }
          return false;
        },
        child: items.isEmpty
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  AppEmptyState(
                    title: S.current.ordersEmptyTitle,
                    subtitle: S.current.ordersEmptySubtitle,
                  ),
                ],
              )
            : Skeletonizer(
                enabled: isLoading,
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 120),
                  itemCount: items.length + 1,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: context.colors.border),

                  /// first item = the top divider
                  itemBuilder: (context, index) {
                    if (index == 0) return const SizedBox.shrink();
                    final item = items[index - 1];
                    return RequestRow(
                      item: item,
                      showDetails: true,
                      onTap: () => _open(context, state.source, item),
                    );
                  },
                ),
              ),
      ),
    );
  }

  void _open(
    BuildContext context,
    RequestsSource source,
    RequestWithStage item,
  ) {
    switch (source) {
      case RequestsSource.mine:
        RequestDetailsNavigator.openEmployeeRequest(context, item);
      case RequestsSource.submitted:
        RequestDetailsNavigator.openSubmittedRequest(context, item);
      case RequestsSource.kafeel:
        RequestDetailsNavigator.openKafeelRequest(context, item);
    }
  }

  static final List<RequestWithStage> _skeletonItems = List.filled(
    6,
    RequestWithStage(
        odooStageId: 1, requesterFullName: '', managerFullName: ''),
  );
}
