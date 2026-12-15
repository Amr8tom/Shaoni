import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../generated/l10n.dart';
import '../../../../theme/presentation/controller/theme_cubit.dart';

/// "فاتح ⌄" pill: picks the light or the dark (black) theme.
class ThemeDropdown extends StatelessWidget {
  const ThemeDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().state.isDark;
    final chevronSize = AppSizes.iconMd * 0.83;

    return PopupMenuButton<bool>(
      initialValue: isDark,
      color: context.colors.surface,
      onSelected: (value) => context.read<ThemeCubit>().setDark(value),
      itemBuilder: (_) => [
        _item(context, S.current.profileThemeLight, false),
        _item(context, S.current.profileThemeDark, true),
      ],
      child: Container(
        height: AppSizes.settingsPillHeight,
        padding: EdgeInsets.symmetric(horizontal: AppSizes.iconPadding),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(AppSizes.settingsPillHeight / 2),
          border: Border.all(color: context.colors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isDark ? S.current.profileThemeDark : S.current.profileThemeLight,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.colors.textSecondary,
                    fontWeight: FontWeight.w500,
                    fontSize: AppSizes.iconXs,
                  ),
            ),
            const Sizer(width: 10),

            /// Same icon as the row arrow, turned down (like the design)
            RotatedBox(
              quarterTurns: 3,
              child: SvgPicture.asset(
                AssetRes.profileDropdownChevronIcon,
                width: chevronSize,
                height: chevronSize,
                colorFilter: ColorFilter.mode(
                  context.colors.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PopupMenuItem<bool> _item(BuildContext context, String label, bool value) {
    return PopupMenuItem<bool>(
      value: value,
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: context.colors.textPrimary,
            ),
      ),
    );
  }
}
