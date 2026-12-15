import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../core/utils/helpers/string_normalizer.dart';
import '../../../../../generated/l10n.dart';
import '../../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../../../../navigation/presentation/widgets/user_avatar.dart';
import 'profile_info_item.dart';

/// Card on top of the profile: photo, name, phone, city and nationality.
class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select((NavigationCubit cubit) => cubit.state.user);
    final textTheme = Theme.of(context).textTheme;
    final smallIconSize = AppSizes.iconSm;
    final phone = user?.phoneNumber ?? '';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: AppSizes.screenPadding * 1.25,
        bottom: AppSizes.padding * 0.75,
        left: AppSizes.screenPadding,
        right: AppSizes.screenPadding,
      ),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        border: Border.all(color: context.colors.border),
      ),
      child: Column(
        children: [
          /// Photo (same as before)
          UserAvatar(size: AppSizes.profileAvatarSize),
          const Sizer(height: 7),

          /// Name
          Text(
            user?.fullName ?? '',
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(
              color: context.colors.textPrimary,
              fontWeight: FontWeight.w400,
              fontSize: AppSizes.fontSizeMd,
            ),
          ),

          /// Phone (always left to right)
          if (phone.isNotEmpty)
            Text(
              phone,
              textDirection: TextDirection.ltr,
              style: textTheme.bodySmall?.copyWith(
                color: context.colors.primary,
                fontWeight: FontWeight.w500,
                fontSize: AppSizes.iconXs,
              ),
            ),
          const Sizer(height: 14),
          Divider(height: 1, color: context.colors.border),
          const Sizer(height: 13),

          /// City + nationality
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ProfileInfoItem(
                icon: SvgPicture.asset(
                  AssetRes.profileLocationIcon,
                  width: smallIconSize,
                  height: smallIconSize,
                  colorFilter: ColorFilter.mode(
                    context.colors.textHint,
                    BlendMode.srcIn,
                  ),
                ),
                text: StringNormalizer.isJeddah(user?.city)
                    ? S.current.jeddah
                    : S.current.makka,
              ),
              const Sizer(width: 30),
              ProfileInfoItem(
                icon: Icon(
                  Icons.flag_outlined,
                  size: smallIconSize,
                  color: context.colors.textHint,
                ),
                text: StringNormalizer.isSaudi(user?.nationality)
                    ? S.current.saudi
                    : S.current.nonSaudi,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
