import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../generated/l10n.dart';
import '../../../language/presentation/controller/language_cubit.dart';

/// "English 文A" at the top: switches to the other language right away.
/// Arabic is the default, so it shows "English" until the user switches.
class SplashLanguageToggle extends StatelessWidget {
  const SplashLanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = S.current.localeee != 'en';
    final iconSize = AppSizes.iconMd * 0.83;

    return GestureDetector(
      onTap: () =>
          context.read<LanguageCubit>().changeLanguage(isArabic ? 'en' : 'ar'),
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,

        /// Text then icon in both languages (like the design)
        textDirection: TextDirection.ltr,
        children: [
          Text(
            isArabic ? S.current.languageEnglish : S.current.languageArabic,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: ColorRes.primary,
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.fontSizeSm * 0.94,
                ),
          ),
          const Sizer(width: 5),
          SvgPicture.asset(
            AssetRes.profileLanguageIcon,
            width: iconSize,
            height: iconSize,
            colorFilter:
                const ColorFilter.mode(ColorRes.primary, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}
