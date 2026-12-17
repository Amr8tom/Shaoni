import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/extensions/navigation_extension.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../core/routing/route_names.dart';
import '../../../../../generated/l10n.dart';
import '../../../../language/presentation/controller/language_cubit.dart';

/// "عربي | EN" switch. Changes the app language and reopens the profile tab.
class LanguageSegment extends StatelessWidget {
  const LanguageSegment({super.key});

  @override
  Widget build(BuildContext context) {
    final currentCode =
        context.read<LanguageCubit>().currentLanguage.languageCode;

    return Container(
      height: AppSizes.settingsPillHeight,
      padding: EdgeInsets.all(AppSizes.xs * 1.25),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.settingsPillHeight / 2),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _option(context, S.current.profileLangArabic, 'ar', currentCode),
          _option(context, S.current.profileLangEnglish, 'en', currentCode),
        ],
      ),
    );
  }

  Widget _option(
    BuildContext context,
    String label,
    String code,
    String currentCode,
  ) {
    final isSelected = code == currentCode;

    return GestureDetector(
      onTap: isSelected ? null : () => _changeLanguage(context, code),
      child: Container(
        width: AppSizes.langSegmentWidth,
        height: AppSizes.langSegmentHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? context.colors.mint : null,
          borderRadius: BorderRadius.circular(AppSizes.langSegmentHeight),
        ),
        padding: EdgeInsets.symmetric(horizontal: AppSizes.xs),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected
                      ? context.colors.primary
                      : context.colors.textSecondary,
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.iconXs,
                ),
          ),
        ),
      ),
    );
  }

  /// Same way as the settings language sheet, then back to the profile tab
  Future<void> _changeLanguage(BuildContext context, String code) async {
    await context.read<LanguageCubit>().changeLanguage(code);
    if (!context.mounted) return;
    context.pushReplacementNamed(
      DRoutesName.navigationMenuRoute,
      arguments: const {'initialIndex': 4},
    );
  }
}
