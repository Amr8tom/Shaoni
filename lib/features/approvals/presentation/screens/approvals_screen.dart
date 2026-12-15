import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/empty/app_empty_state.dart';
import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../generated/l10n.dart';
import '../../../../core/constants/app_sizes.dart';
import '../controller/approvals_cubit.dart';
import '../widgets/approval_card.dart';
import '../widgets/approvals_tabs.dart';

/// Approvals tab. The [ApprovalsCubit] is provided by the navigation screen
/// (the nav bar badge and the app bar count use it too).
class ApprovalsScreen extends StatelessWidget {
  const ApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final requests = context.select(
      (ApprovalsCubit cubit) => cubit.state.visibleRequests,
    );

    return ColoredBox(
      color: context.colors.background,
      child: RefreshIndicator(
        color: context.colors.primary,
        onRefresh: () => context.read<ApprovalsCubit>().getApprovals(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
          children: [
            const Sizer(height: 24),

            /// Awaiting decision / decided
            const ApprovalsTabs(),
            const Sizer(height: 30),

            /// Cards or empty state
            if (requests.isEmpty)
              AppEmptyState(
                title: S.current.approvalsEmptyTitle,
                subtitle: S.current.approvalsEmptySubtitle,
              )
            else
              for (final request in requests) ...[
                ApprovalCard(request: request),
                const Sizer(height: 20),
              ],

            /// Room for the floating navigation bar
            const Sizer(height: 100),
          ],
        ),
      ),
    );
  }
}
