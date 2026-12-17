import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';
import 'package:shaoni/core/routing/route_names.dart';

import '../../../../common/widgets/language/app_language_toggle.dart';
import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/colors.dart';
import '../models/onboarding_model.dart';
import '../widgets/onboarding_next_button.dart';
import '../widgets/onboarding_page_widget.dart';
import '../widgets/onboarding_previous_button.dart';
import '../widgets/page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _duration = Duration(milliseconds: 300);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) => setState(() => _currentPage = page);

  void _goToNextPage(int total) {
    if (_currentPage < total - 1) {
      _pageController.nextPage(duration: _duration, curve: Curves.easeInOut);
    } else {
      context.pushNamed(DRoutesName.loginRoute);
    }
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
          duration: _duration, curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    /// Rebuild when the language toggle changes the locale
    Localizations.localeOf(context);
    final pages = OnboardingData.getPages(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      /// White bars with dark icons (same as the splash)
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: ColorRes.white,
        systemNavigationBarColor: ColorRes.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: ColorRes.white,
        body: SafeArea(
          child: Column(
            children: [
              const Sizer(height: 20),

              /// Language
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
                child: const Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: AppLanguageToggle(),
                ),
              ),
              const Sizer(height: 16),

              /// Pages
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  itemCount: pages.length,
                  itemBuilder: (context, index) =>
                      OnboardingPageWidget(page: pages[index]),
                ),
              ),

              /// Dots + buttons
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSizes.screenPadding,
                  20,
                  AppSizes.screenPadding,
                  17,
                ),
                child: Column(
                  children: [
                    PageIndicator(
                      currentPage: _currentPage,
                      totalPages: pages.length,
                    ),
                    const Sizer(height: 24),
                    Row(
                      children: [
                        /// No "previous" on the first page
                        if (_currentPage > 0) ...[
                          Expanded(
                            child: OnboardingPreviousButton(
                              onTap: _goToPreviousPage,
                            ),
                          ),
                          const Sizer(width: 12),
                        ],
                        Expanded(
                          flex: 2,
                          child: OnboardingNextButton(
                            onTap: () => _goToNextPage(pages.length),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
