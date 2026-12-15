import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/asset_resources.dart';
import '../../../core/routing/route_names.dart';
import 'app_bar_back_button.dart';
import 'app_bar_icon_button.dart';
import 'header_title.dart';

/// New design app bar: big title + subtitle, with icon buttons on the other side.
///
/// - [title] / [subtitle] change from screen to screen.
/// - The notification bell is shown by default, hide it with [showNotification].
/// - Pass [actions] to add more buttons (search, filter, ...) before the bell.
/// - [showBackButton] adds the square back button before the title.
class DHeaderAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DHeaderAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.showNotification = true,
    this.showNotificationDot = false,
    this.showBackButton = false,
    this.bgColor,
    this.appHeight,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final bool showNotification;
  final bool showNotificationDot;
  final bool showBackButton;
  final Color? bgColor;
  final double? appHeight;

  @override
  Widget build(BuildContext context) {
    /// Light status bar icons on the dark theme, dark icons on the light one
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.isDarkTheme
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Container(
        color: bgColor ?? context.colors.background,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
            child: Row(
              children: [
                /// Back (inner screens)
                if (showBackButton) ...[
                  const AppBarBackButton(),
                  SizedBox(width: AppSizes.padding * 0.75),
                ],

                /// Title + subtitle
                Expanded(
                  child: HeaderTitle(title: title, subtitle: subtitle),
                ),

                /// Extra actions from the screen (search, filter, ...)
                ...?actions,

                /// Notification bell
                if (showNotification)
                  AppBarIconButton(
                    iconPath: AssetRes.homeBellIcon,
                    showDot: showNotificationDot,
                    onTap: () =>
                        context.pushNamed(DRoutesName.notificationsRoute),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(appHeight ?? AppSizes.appBarHeight * 1.5);
}
