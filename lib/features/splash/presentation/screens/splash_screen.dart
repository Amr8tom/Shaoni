import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/device/device_utility.dart';
import '../../../../core/local_storage/session_storage/session_storage.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../../generated/l10n.dart';
import '../widgets/splash_brand.dart';
import '../../../../common/widgets/language/app_language_toggle.dart';
import '../widgets/splash_start_button.dart';

/// Splash: logo + app name.
/// Logged in → goes to home after a short delay (no button / language).
/// Not logged in → language switch + "start now" (opens onboarding).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final _session = serviceLocator<SessionStorage>();
  late final String? token = _session.token;

  /// A persisted token only counts as a real session once e-mail OTP has been
  /// verified. Login saves the token but leaves this `false` until verification.
  bool get _isAuthenticated =>
      token != null && token!.trim().isNotEmpty && _session.isOtpVerified;

  @override
  void initState() {
    super.initState();
    _enforceVerifiedSession();
    _delayBeforeNavigation();
  }

  /// A token left behind by an interrupted login (app killed before OTP) is
  /// cleared so the user is forced to log in again.
  void _enforceVerifiedSession() {
    if (token != null && token!.trim().isNotEmpty && !_session.isOtpVerified) {
      _session.clearSession();
    }
  }

  @override
  void dispose() {
    DDeviceUtils.setStatusBarColor(ColorRes.primary);
    DDeviceUtils.setNavigationBarColor(ColorRes.primary);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /// Rebuild when the language toggle changes the locale
    Localizations.localeOf(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      /// White bars with dark icons
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: ColorRes.white,
        systemNavigationBarColor: ColorRes.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: ColorRes.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
            child: Column(
              children: [
                const Sizer(height: 20),

                /// Language (only before login)
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: _isAuthenticated
                      ? const SizedBox.shrink()
                      : const AppLanguageToggle(),
                ),

                const Expanded(child: Center(child: SplashBrand())),

                /// Footer
                Text(
                  S.current.splashFooter,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: ColorRes.textHint,
                        fontWeight: FontWeight.w500,
                        fontSize: AppSizes.iconXs,
                      ),
                ),
                const Sizer(height: 13),
                if (!_isAuthenticated)
                  SplashStartButton(
                    onTap: () => context.pushReplacementNamed(
                      DRoutesName.onBoardingRoute,
                    ),
                  ),
                const Sizer(height: 17),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Logged in → home after the same delay as before
  Future<void> _delayBeforeNavigation() async {
    if (!_isAuthenticated) return;
    await Future.delayed(const Duration(seconds: 4, milliseconds: 500));
    if (!mounted) return;
    context.pushReplacementNamed(DRoutesName.navigationMenuRoute);
  }
}
