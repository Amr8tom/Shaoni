import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/utils/helpers/string_normalizer.dart';
import '../controllers/navigation_cubit.dart';

/// Round user photo: network image when available, otherwise the
/// man / woman placeholder picked from the user's gender.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    this.userImage,
    this.size,
  });

  final String? userImage;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final controller = context.read<NavigationCubit>();
    final isMale = StringNormalizer.isMale(controller.state.user?.gender);
    final placeholder = Image.asset(
      isMale ? AssetRes.man1 : AssetRes.woman,
      fit: BoxFit.fill,
    );

    return Container(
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
      padding: EdgeInsets.all(3.w), // white border
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ColorRes.primary.withValues(alpha: 0.1),
        ),
        child: ClipOval(
          child: userImage != null
              ? Image.network(
                  userImage!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => placeholder,
                )
              : placeholder,
        ),
      ),
    );
  }
}
