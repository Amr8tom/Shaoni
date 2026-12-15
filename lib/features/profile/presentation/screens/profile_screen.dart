import 'package:flutter/material.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/theme_extension.dart';
import '../widgets/account/profile_account_section.dart';
import '../widgets/info_card/profile_info_card.dart';
import '../widgets/notifications/profile_notifications_section.dart';
import '../widgets/preferences/profile_preferences_section.dart';

/// Profile tab: user card, preferences, notifications and account actions.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
        child: const Column(
          children: [
            Sizer(height: 20),
            ProfileInfoCard(),
            ProfilePreferencesSection(),
            ProfileNotificationsSection(),
            ProfileAccountSection(),

            /// Room for the floating navigation bar
            Sizer(height: 120),
          ],
        ),
      ),
    );
  }
}
