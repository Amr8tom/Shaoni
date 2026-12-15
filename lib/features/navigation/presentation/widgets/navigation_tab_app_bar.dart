import 'package:flutter/material.dart';

import '../../../../common/widgets/appbar/header_app_bar.dart';
import '../../../../generated/l10n.dart';
import '../../../approvals/presentation/widgets/approvals_count_badge.dart';
import '../../../details_and_edit_for_requests/presentation/widgets/my_requests/requests_search_action.dart';
import '../../../details_and_edit_for_requests/presentation/widgets/my_requests/requests_filter_action.dart';

/// The [DHeaderAppBar] of each bottom navigation tab.
PreferredSizeWidget navigationTabAppBar({required int index}) {
  return switch (index) {
    /// Home
    0 => DHeaderAppBar(
        title: S.current.homeTitle,
        subtitle: S.current.homeSubtitle,
        showNotificationDot: true,
      ),

    /// Services
    1 => DHeaderAppBar(
        title: S.current.servicesTitle,
        subtitle: S.current.servicesSubtitle,
        showNotificationDot: true,
      ),

    /// My requests (filter)
    2 => DHeaderAppBar(
        title: S.current.ordersTitle,
        subtitle: S.current.ordersSubtitle,
        showNotification: false,
        actions: const [RequestsSearchAction(), RequestsFilterAction()],
      ),

    /// Approvals (pending count)
    3 => DHeaderAppBar(
        title: S.current.approvalsTitle,
        subtitle: S.current.approvalsSubtitle,
        showNotification: false,
        actions: const [ApprovalsCountBadge()],
      ),

    /// Profile
    _ => DHeaderAppBar(
        title: S.current.profile,
        subtitle: S.current.profileSubtitle,
        showNotificationDot: true,
      ),
  };
}
