import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/asset_resources.dart';
import '../../../../../generated/l10n.dart';
import '../../../../theme/presentation/controller/theme_cubit.dart';
import '../common/settings_icon_tile.dart';
import '../common/settings_section_title.dart';
import '../common/settings_tile.dart';
import '../common/ui_only_switch.dart';
import 'language_segment.dart';
import 'theme_dropdown.dart';

/// Language, appearance (light / dark) and fingerprint (UI only for now).
class ProfilePreferencesSection extends StatelessWidget {
  const ProfilePreferencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.select((ThemeCubit cubit) => cubit.state.isDark);
    const rowPadding = 17.5;

    return Column(
      children: [
        SettingsSectionTitle(title: S.current.profileSectionPreferences),
        SettingsTile(
          icon: const SettingsIconTile(iconPath: AssetRes.profileLanguageIcon),
          title: S.current.profileLanguage,
          subtitle: S.current.profileLanguageValue,
          trailing: const LanguageSegment(),
          verticalPadding: rowPadding,
        ),
        SettingsTile(
          icon:
              const SettingsIconTile(iconPath: AssetRes.profileAppearanceIcon),
          title: S.current.profileAppearance,
          subtitle:
              isDark ? S.current.profileThemeDark : S.current.profileThemeLight,
          trailing: const ThemeDropdown(),
          verticalPadding: rowPadding,
        ),

        /// Fingerprint: UI only, no logic yet
        SettingsTile(
          icon:
              const SettingsIconTile(iconPath: AssetRes.profileFingerprintIcon),
          title: S.current.profileBiometric,
          subtitle: S.current.profileBiometricSubtitle,
          trailing: const UiOnlySwitch(initialValue: true),
          verticalPadding: rowPadding,
        ),
      ],
    );
  }
}
