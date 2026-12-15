import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/constants/app_sizes.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/local_storage/session_storage/session_storage.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../../generated/l10n.dart';
import '../controllers/navigation_cubit.dart';
import 'user_avatar.dart';

class ProfileHeader extends StatelessWidget {
  final String? userName;
  final String? userImage;

  const ProfileHeader({
    super.key,
    this.userName,
    this.userImage,
  });

  @override
  Widget build(BuildContext context) {
    final controller = context.read<NavigationCubit>();

    // Falls back to the name cached at login so a returning user never sees the
    // "please sign in" placeholder while the profile is (re)loading.
    final cachedName = serviceLocator<SessionStorage>().userName;
    final displayName = controller.state.user?.fullName ??
        ((cachedName != null && cachedName.trim().isNotEmpty)
            ? cachedName
            : "sign in again");

    return GestureDetector(
      onTap: () {
        /// Profile tab (after Approvals)
        controller.changeIndex(4);
      },
      child: SizedBox(
        width: AppSizes.widthcontainer * 1.8,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Profile avatar
            UserAvatar(userImage: userImage),

            const Sizer(width: 8),

            /// User info column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.current.welcome,
                    style: TextStyle(
                      color: ColorRes.white.withValues(alpha: 0.9),
                      fontSize: AppSizes.fontSizeMd,
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                      letterSpacing: 0.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Sizer(height: 2),
                  Text(
                    displayName,
                    style: TextStyle(
                      color: ColorRes.white,
                      fontSize: AppSizes.fontSizeSm,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      letterSpacing: 0.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
