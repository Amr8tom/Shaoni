import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/common/custom_ui.dart';
import 'package:shaoni/core/constants/app_sizes.dart';
import 'package:shaoni/core/constants/colors.dart';
import 'package:shaoni/core/service_locator/service_locator.dart';
import 'package:shaoni/features/notifications/presentation/controller/notification_cubit.dart';
import 'package:shaoni/features/notifications/presentation/widget/notification_card.dart';

import '../../../common/widgets/appbar/appbar.dart';
import '../../../common/widgets/sized_boxes/sizer.dart';
import '../../../generated/l10n.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => serviceLocator<NotificationCubit>(),
      child: Scaffold(
        backgroundColor: ColorRes.scaffoldBG,
        appBar: DAppBar(showBackArrow: true, title: S.current.notifications),
        extendBodyBehindAppBar: true,
        body: Column(
          children: [
            const Sizer(height: 180),
            const Expanded(child: _NotificationList()),
          ],
        ),
      ),
    );
  }
}

class _NotificationList extends StatefulWidget {
  const _NotificationList();

  @override
  State<_NotificationList> createState() => _NotificationListState();
}

class _NotificationListState extends State<_NotificationList> {
  final ScrollController _scrollController = ScrollController();
  int? _expandedId;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      context.read<NotificationCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationCubit, NotificationState>(
      builder: (context, state) {
        if (state.status.isLoading) {
          return Center(
            child: CircularProgressIndicator(color: ColorRes.primary),
          );
        }

        if (state.isEmpty) {
          return CustomUI.noData();
        }

        if (state.status.isError && state.items.isEmpty) {
          return CustomUI.noData();
        }

        return RefreshIndicator(
          color: ColorRes.primary,
          onRefresh: () => context.read<NotificationCubit>().loadFirstPage(),
          child: ListView.builder(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.md,
              vertical: AppSizes.sm,
            ),
            itemCount: state.items.length + (state.hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= state.items.length) {
                return Padding(
                  padding: EdgeInsets.all(AppSizes.md),
                  child: Center(
                    child: CircularProgressIndicator(color: ColorRes.primary),
                  ),
                );
              }

              final notification = state.items[index];
              return NotificationCard(
                notification: notification,
                isExpanded: _expandedId == notification.id,
                onTap: () {
                  setState(() {
                    _expandedId =
                        _expandedId == notification.id ? null : notification.id;
                  });
                },
              );
            },
          ),
        );
      },
    );
  }
}
