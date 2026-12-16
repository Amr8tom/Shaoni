import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/empty/app_empty_state.dart';
import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/theme_extension.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../../generated/l10n.dart';
import '../controller/notification_cubit.dart';
import 'notification_card.dart';
import 'notifications_sheet_header.dart';

/// Opens the notifications bottom sheet (from the bell in the app bars).
Future<void> showNotificationsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => BlocProvider(
      create: (_) => serviceLocator<NotificationCubit>(),
      child: const NotificationsSheet(),
    ),
  );
}

/// White sheet with the notifications list (loads more near the end).
class NotificationsSheet extends StatelessWidget {
  const NotificationsSheet({super.key});

  static const double _loadMoreOffset = 300;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scrollController) => Container(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
        decoration: BoxDecoration(
          color: context.colors.background,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSizes.borderRadiusSheet),
          ),
        ),
        child: Column(
          children: [
            const NotificationsSheetHeader(),
            Expanded(child: _list(context, scrollController)),
          ],
        ),
      ),
    );
  }

  Widget _list(BuildContext context, ScrollController scrollController) {
    final cubit = context.read<NotificationCubit>();
    final state = context.watch<NotificationCubit>().state;

    if (state.status.isLoading) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }

    return RefreshIndicator(
      color: context.colors.primary,
      onRefresh: cubit.loadFirstPage,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          final metrics = notification.metrics;
          if (metrics.pixels >= metrics.maxScrollExtent - _loadMoreOffset) {
            cubit.loadMore();
          }
          return false;
        },
        child: state.items.isEmpty
            ? ListView(
                controller: scrollController,
                children: [
                  AppEmptyState(
                    title: S.current.notificationsEmptyTitle,
                    subtitle: S.current.notificationsEmptySubtitle,
                  ),
                ],
              )
            : ListView.separated(
                controller: scrollController,
                padding: EdgeInsets.only(bottom: AppSizes.screenPadding),
                itemCount: state.items.length + (state.hasMore ? 1 : 0),
                separatorBuilder: (_, __) => const Sizer(height: 12),
                itemBuilder: (context, index) {
                  /// Spinner while the next page loads
                  if (index >= state.items.length) {
                    return Padding(
                      padding: EdgeInsets.all(AppSizes.padding),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: context.colors.primary,
                        ),
                      ),
                    );
                  }
                  return NotificationCard(notification: state.items[index]);
                },
              ),
      ),
    );
  }
}
