import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';

import '../../common/widgets/sized_boxes/sizer.dart';
import '../../core/constants/app_sizes.dart';
import 'presentation/widgets/attention_requests/attention_requests_section.dart';
import 'presentation/widgets/greeting/home_greeting.dart';
import 'presentation/widgets/latest_requests/latest_requests_section.dart';
import 'presentation/widgets/leave_balance/leave_balance_card.dart';
import 'presentation/widgets/quick_services/quick_services_section.dart';

/// Home tab. The header (title, subtitle, bell) is the `DHeaderAppBar`
/// set by the navigation screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.colors.background,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Sizer(height: 24),

            /// Greeting + dates + photo
            HomeGreeting(),
            Sizer(height: 21),

            /// Annual leave balance
            LeaveBalanceCard(),
            Sizer(height: 28),

            /// Quick services
            QuickServicesSection(),
            Sizer(height: 24),

            /// Needs your attention
            AttentionRequestsSection(),
            Sizer(height: 28),

            /// Latest requests
            LatestRequestsSection(),

            /// Room for the floating navigation bar
            Sizer(height: 120),
          ],
        ),
      ),
    );
  }
}
