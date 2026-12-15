import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/local_storage/session_storage/session_storage.dart';
import '../../../../../core/service_locator/service_locator.dart';
import '../../../../../generated/l10n.dart';
import '../../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../../../../navigation/presentation/widgets/user_avatar.dart';

/// "Good morning, name" + today's gregorian and hijri dates + user photo.
class HomeGreeting extends StatelessWidget {
  const HomeGreeting({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<NavigationCubit>().state.user;
    final cachedName = serviceLocator<SessionStorage>().userName;
    final fullName = user?.fullName ?? cachedName ?? '';
    final firstName = fullName.trim().split(' ').first;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Greeting + first name
              Text(
                '${_greeting()} $firstName',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w400,
                      fontSize: AppSizes.fontSizeMd,
                    ),
              ),
              const Sizer(height: 2),

              /// Gregorian . Hijri date
              Text(
                _todayDates(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: context.colors.textHint,
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.iconXs,
                    ),
              ),
            ],
          ),
        ),
        const Sizer(width: 12),

        /// User photo (same old gender placeholder logic)
        UserAvatar(size: AppSizes.homeAvatarSize),
      ],
    );
  }

  String _greeting() => DateTime.now().hour < 12
      ? S.current.homeGoodMorning
      : S.current.homeGoodEvening;

  String _todayDates() {
    final locale = S.current.localeee;
    final gregorian = DateFormat('d MMM yyyy', locale).format(DateTime.now());
    HijriCalendar.setLocal(locale);
    final hijri = HijriCalendar.now().toFormat('dd MMMM yyyy');
    return '$gregorian . $hijri';
  }
}
