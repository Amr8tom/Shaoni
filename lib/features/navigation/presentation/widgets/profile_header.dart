import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shaoni/core/constants/app_sizes.dart';
import 'package:shaoni/core/utils/helpers/string_normalizer.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/local_storage/session_storage/session_storage.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../../../../generated/l10n.dart';
import '../controllers/navigation_cubit.dart';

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
    final isMale = StringNormalizer.isMale(controller.state.user?.gender);

    // Falls back to the name cached at login so a returning user never sees the
    // "please sign in" placeholder while the profile is (re)loading.
    final cachedName = serviceLocator<SessionStorage>().userName;
    final displayName = controller.state.user?.fullName ??
        ((cachedName != null && cachedName.trim().isNotEmpty)
            ? cachedName
            : " please sign in");

    return GestureDetector(
      onTap: () {
        controller.changeIndex(3);
      },
      child: SizedBox(
        width: AppSizes.widthcontainer * 1.8,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Profile avatar with enhanced design
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorRes.white,
                boxShadow: [
                  BoxShadow(
                    color: ColorRes.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                  BoxShadow(
                    color: ColorRes.white.withValues(alpha: 0.5),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              padding: EdgeInsets.all(3.w), // This creates the white border
              child: Container(
                // width: 100,
                // height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorRes.primary.withValues(alpha: 0.1),
                ),
                child: ClipOval(
                  child: userImage != null
                      ? Image.network(
                          userImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              isMale ? AssetRes.man1 : AssetRes.woman,
                              fit: BoxFit.fill,
                            );
                          },
                        )
                      : Image.asset(
                          isMale ? AssetRes.man1 : AssetRes.woman,
                          fit: BoxFit.fill,
                        ),
                ),
              ),
            ),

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
