import 'package:flutter/material.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/extensions/navigation_extension.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../core/routing/route_names.dart';
import '../../../../../generated/l10n.dart';
import '../../../../navigation/presentation/widgets/show_logout_dialog.dart';
import '../common/row_chevron.dart';
import '../common/settings_icon_tile.dart';
import '../common/settings_section_title.dart';
import '../common/settings_tile.dart';

/// Change passcode, help, about and logout.
class ProfileAccountSection extends StatelessWidget {
  const ProfileAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SettingsSectionTitle(title: S.current.profileSectionAccount),
        SettingsTile(
          icon: const SettingsIconTile(iconPath: AssetRes.profilePasscodeIcon),
          title: S.current.profileChangePasscode,
          trailing: const RowChevron(),
          onTap: () => context.pushNamed(
            DRoutesName.addNewPasswordRoute,
            arguments: const {'fromProfile': true},
          ),
        ),
        SettingsTile(
          icon: const SettingsIconTile(iconPath: AssetRes.profileHelpIcon),
          title: S.current.profileHelpSupport,
          trailing: const RowChevron(),
          onTap: () => context.pushNamed(DRoutesName.termsAndConditionRoute),
        ),
        SettingsTile(
          icon: const SettingsIconTile(iconPath: AssetRes.profileAboutIcon),
          title: S.current.profileAbout,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.current.profileAppVersion,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.iconXs,
                    ),
              ),
              const Sizer(width: 8),
              const RowChevron(),
            ],
          ),
          onTap: () => context.pushNamed(DRoutesName.termsAndConditionRoute),
        ),
        SettingsTile(
          icon: SettingsIconTile(
            iconPath: AssetRes.profileLogoutIcon,
            backgroundColor: context.colors.logoutTile,
            keepIconColor: true,
          ),
          title: S.current.profileLogout,
          trailing: const RowChevron(),
          showDivider: false,
          onTap: () => showLogoutDialog(context),
        ),
      ],
    );
  }
}
