import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/chips/app_choice_chip.dart';
import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../generated/l10n.dart';
import '../controller/approvals_cubit.dart';

/// "Awaiting decision" (with count) and "Decided" chips.
class ApprovalsTabs extends StatelessWidget {
  const ApprovalsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ApprovalsCubit>();
    final state = context.watch<ApprovalsCubit>().state;

    return Row(
      children: [
        AppChoiceChip(
          title: S.current.approvalsPending,
          count: state.pending.length,
          isSelected: state.selectedTab == ApprovalsTab.pending,
          onTap: () => cubit.selectTab(ApprovalsTab.pending),
        ),
        const Sizer(width: 10),
        AppChoiceChip(
          title: S.current.approvalsDone,
          isSelected: state.selectedTab == ApprovalsTab.decided,
          onTap: () => cubit.selectTab(ApprovalsTab.decided),
        ),
      ],
    );
  }
}
