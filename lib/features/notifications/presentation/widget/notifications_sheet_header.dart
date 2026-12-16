import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/theme_extension.dart';
import '../../../../generated/l10n.dart';
import '../controller/notification_cubit.dart';

/// Drag handle + "الإشعارات" + count.
class NotificationsSheetHeader extends StatelessWidget {
  const NotificationsSheetHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final count = context.select(
      (NotificationCubit cubit) => cubit.state.totalCount,
    );

    return Column(
      children: [
        const Sizer(height: 10),
        Container(
          width: AppSizes.sheetHandleWidth,
          height: AppSizes.xs,
          decoration: BoxDecoration(
            color: context.colors.border,
            borderRadius: BorderRadius.circular(AppSizes.xs),
          ),
        ),
        const Sizer(height: 24),
        Row(
          children: [
            Expanded(
              child: Text(
                S.current.notificationsTitle,
                style: textTheme.titleLarge?.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.fontSizeMd,
                ),
              ),
            ),
            Text(
              S.current.notificationsCount(count),
              style: textTheme.bodyMedium?.copyWith(
                color: context.colors.primary,
                fontSize: AppSizes.iconSm * 0.875,
              ),
            ),
          ],
        ),
        const Sizer(height: 28),
      ],
    );
  }
}
