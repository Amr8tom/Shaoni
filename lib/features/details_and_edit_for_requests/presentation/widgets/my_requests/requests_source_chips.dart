import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/widgets/chips/app_choice_chip.dart';
import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../generated/l10n.dart';
import '../../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../../../../navigation/presentation/helpers/user_role.dart';
import '../../controller/my_requests_cubit.dart';

/// "My requests / submitted / kafeel" switch.
/// Shown only for managers and kafeel (others have only their requests).
class RequestsSourceChips extends StatelessWidget {
  const RequestsSourceChips({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select((NavigationCubit cubit) => cubit.state.user);
    final isManager = user.isManager;
    final isKafeel = user?.isKafeel ?? false;
    if (!isManager && !isKafeel) return const SizedBox.shrink();

    final cubit = context.read<MyRequestsCubit>();
    final selected = context.select(
      (MyRequestsCubit cubit) => cubit.state.source,
    );

    Widget chip(String title, RequestsSource source) => AppChoiceChip(
          title: title,
          isSelected: selected == source,
          onTap: () => cubit.selectSource(source),
        );

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            chip(S.current.myOrders, RequestsSource.mine),
            if (isManager) ...[
              const Sizer(width: 8),
              chip(S.current.submittedRequests, RequestsSource.submitted),
            ],
            if (isKafeel) ...[
              const Sizer(width: 8),
              chip(S.current.kafeelRequests, RequestsSource.kafeel),
            ],
          ],
        ),
      ),
    );
  }
}
