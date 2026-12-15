import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/asset_resources.dart';
import '../../../../../generated/l10n.dart';
import '../../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../../../../navigation/presentation/helpers/user_role.dart';
import '../common/settings_icon_tile.dart';
import '../common/settings_section_title.dart';
import '../common/settings_switch.dart';
import '../common/settings_tile.dart';
import '../common/ui_only_switch.dart';

/// Notification switches.
/// Approvals follows the user role (on for managers, off for others);
/// request status and news are UI only for now.
class ProfileNotificationsSection extends StatelessWidget {
  const ProfileNotificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isManager = context.select(
      (NavigationCubit cubit) => cubit.state.user.isManager,
    );

    return Column(
      children: [
        SettingsSectionTitle(title: S.current.profileSectionNotifications),
        SettingsTile(
          icon: const SettingsIconTile(iconPath: AssetRes.profileApprovalsIcon),
          title: S.current.profileNotifApprovals,
          trailing: SettingsSwitch(value: isManager),
        ),
        SettingsTile(
          icon: const SettingsIconTile(
            iconPath: AssetRes.profileRequestStatusIcon,
          ),
          title: S.current.profileNotifRequestStatus,
          trailing: const UiOnlySwitch(initialValue: true),
        ),
        SettingsTile(
          icon: const SettingsIconTile(iconPath: AssetRes.profileNewsIcon),
          title: S.current.profileNotifNews,
          trailing: const UiOnlySwitch(),
        ),
      ],
    );
  }
}
