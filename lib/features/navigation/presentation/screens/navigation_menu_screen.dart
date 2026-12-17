import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/common/widgets/navigationbar/bottom_navigation_bar.dart';
import 'package:shaoni/core/constants/app_sizes.dart';
import 'package:shaoni/core/theme/custom_themes/colors_theme.dart';
import 'package:shaoni/core/theme/theme.dart';
import 'package:shaoni/features/theme/presentation/controller/theme_cubit.dart';
import 'package:shaoni/features/details_and_edit_for_requests/presentation/controller/my_requests_cubit.dart';
import 'package:shaoni/features/home/presentation/controller/home_cubit.dart';
import 'package:shaoni/features/home/presentation/controller/needs_attention/needs_attention_cubit.dart';
import 'package:upgrader/upgrader.dart';

import '../../../../core/connection/check_for_updates.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../approvals/presentation/controller/approvals_cubit.dart';
import '../controllers/navigation_cubit.dart';
import '../widgets/navigation_tab_app_bar.dart';

class NavigationMenuScreen extends StatelessWidget {
  NavigationMenuScreen({
    super.key,
    this.initialIndex = 0,
  });

  final int initialIndex;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    checkForUpdate(context: context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              serviceLocator<NavigationCubit>()..changeIndex(initialIndex),
        ),
        BlocProvider(create: (context) => serviceLocator<MyRequestsCubit>()),
        BlocProvider(
          create: (context) => serviceLocator<HomeCubit>(),
        ),

        /// home "Needs your attention" section
        BlocProvider(
          create: (context) => serviceLocator<NeedsAttentionCubit>(),
        ),

        /// shared by the approvals tab, its app bar count and the nav badge
        BlocProvider(create: (context) => serviceLocator<ApprovalsCubit>()),
      ],
      child: Builder(
        builder: (context) {
          final controller = context.watch<NavigationCubit>();
          final requestController = context.read<
              MyRequestsCubit>(); // Use read instead of watch for listener logic

          final isDark = context.watch<ThemeCubit>().state.isDark;

          return UpgradeAlert(
            /// The light / dark switch applies to the main tabs
            child: Theme(
              data: isDark
                  ? DAppTheme.darkTheme(context)
                  : DAppTheme.lightTheme(context),
              child: Scaffold(
                /// New header on every tab
                appBar: navigationTabAppBar(index: controller.indx),
                key: scaffoldKey,
                backgroundColor: isDark
                    ? DColorsTheme.dark.background
                    : DColorsTheme.light.background,
                extendBody: true,
                body: BlocConsumer<NavigationCubit, NavigationState>(
                  listener: (context, state) {
                    if (state.status.isSuccess) {
                      /// employee requests (always)
                      requestController.getAllUserRequests(
                          employeeId: state.user!.employeeId ?? 1);

                      /// request statistics chart (needs the freshly loaded
                      /// employee id; storage isn't populated yet on first launch)
                      context
                          .read<HomeCubit>()
                          .getRequestChartData(userId: state.user!.employeeId);

                      /// manager requests (only for managers the manger id 0 which means no manager)
                      if (state.user?.jobTitle == "manager" ||
                          state.user?.managerId == 0) {
                        requestController.getAllManagerRequests(
                            managerID: state.user?.id ?? 1);
                      }

                      /// kafeel requests (only for kafeel)
                      if (state.user?.isKafeel == true) {
                        requestController.getAllKafeelRequests(
                            userId: state.user!.employeeId ?? 1);
                      }
                    }
                  },
                  builder: (context, state) => state.screens[controller.indx],
                ),
                // body: state.screens[controller.indx],
                floatingActionButton: Padding(
                  padding: EdgeInsets.only(
                    left: AppSizes.screenPadding,
                    right: AppSizes.screenPadding,
                    bottom: AppSizes.padding * 0.5,
                  ),
                  child: const CustomBottomNavigationBar(),
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerDocked,
              ),
            ),
          );
        },
      ),
    );
  }
}
