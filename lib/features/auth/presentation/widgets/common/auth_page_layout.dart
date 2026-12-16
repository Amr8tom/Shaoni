import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../common/widgets/appbar/app_bar_back_button.dart';
import '../../../../../common/widgets/language/app_language_toggle.dart';
import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';

/// Shared layout of the login / new password screens:
/// language switch, logo, title + subtitle, then the form [children].
class AuthPageLayout extends StatelessWidget {
  const AuthPageLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    /// Rebuild when the language switch changes the locale
    Localizations.localeOf(context);
    final textTheme = Theme.of(context).textTheme;

    /// Opened from inside the app (e.g. change password) → show a back button
    final canGoBack = Navigator.of(context).canPop();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: ColorRes.white,
        systemNavigationBarColor: ColorRes.white,
      ),
      child: Scaffold(
        backgroundColor: ColorRes.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Sizer(height: 20),
                Row(
                  children: [
                    if (canGoBack) const AppBarBackButton(),
                    const Spacer(),
                    const AppLanguageToggle(),
                  ],
                ),
                const Sizer(height: 56),

                /// Logo
                Center(
                  child: Image.asset(
                    AssetRes.splashMwlLogo,
                    width: AppSizes.authLogoWidth,
                  ),
                ),
                const Sizer(height: 70),

                /// Title + subtitle
                Text(
                  title,
                  style: textTheme.titleLarge?.copyWith(
                    color: ColorRes.textNavy,
                    fontWeight: FontWeight.w400,
                    fontSize: AppSizes.fontSizeMd,
                  ),
                ),
                Text(
                  subtitle,
                  style: textTheme.bodySmall?.copyWith(
                    color: ColorRes.textHint,
                    fontWeight: FontWeight.w500,
                    fontSize: AppSizes.iconXs,
                  ),
                ),
                const Sizer(height: 50),
                ...children,
                const Sizer(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
