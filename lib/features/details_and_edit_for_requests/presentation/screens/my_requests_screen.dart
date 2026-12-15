import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/theme_extension.dart';
import '../controller/my_requests_cubit.dart';
import '../widgets/my_requests/requests_count_row.dart';
import '../widgets/my_requests/requests_list.dart';
import '../widgets/my_requests/requests_search_field.dart';
import '../widgets/my_requests/requests_source_chips.dart';
import '../widgets/my_requests/requests_status_tabs.dart';

/// My requests tab: search, source switch (manager / kafeel), status tabs
/// and the requests list. The cubit is provided by the navigation screen.
class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isSearchOpen = context.select(
      (MyRequestsCubit cubit) => cubit.state.isSearchOpen,
    );

    return ColoredBox(
      color: context.colors.background,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
        child: Column(
          children: [
            const Sizer(height: 20),

            /// Opened from the app bar search icon
            if (isSearchOpen) ...[
              const RequestsSearchField(),
              const Sizer(height: 12),
            ],
            const RequestsSourceChips(),
            const RequestsStatusTabs(),
            const Sizer(height: 20),
            const RequestsCountRow(),
            const Sizer(height: 8),
            const Expanded(child: RequestsList()),
          ],
        ),
      ),
    );
  }
}
