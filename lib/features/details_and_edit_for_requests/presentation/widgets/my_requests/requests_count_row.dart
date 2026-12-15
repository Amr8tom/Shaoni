import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../generated/l10n.dart';
import '../../controller/my_requests_cubit.dart';

/// "طلباتك · 7 طلبات" (title follows the selected source).
class RequestsCountRow extends StatelessWidget {
  const RequestsCountRow({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final source = context.select(
      (MyRequestsCubit cubit) => cubit.state.source,
    );
    final count = context.select(
      (MyRequestsCubit cubit) => cubit.state.visibleItems.length,
    );

    final title = switch (source) {
      RequestsSource.mine => S.current.ordersYourRequests,
      RequestsSource.submitted => S.current.submittedRequests,
      RequestsSource.kafeel => S.current.kafeelRequests,
    };

    return Row(
      children: [
        Text(
          title,
          style: textTheme.bodySmall?.copyWith(
            color: context.colors.textPrimary,
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.iconXs,
          ),
        ),
        const Sizer(width: 6),
        Text(
          S.current.ordersCount(count),
          style: textTheme.bodySmall?.copyWith(
            color: context.colors.textSecondary,
            fontSize: AppSizes.fontSizeTiny,
          ),
        ),
      ],
    );
  }
}
