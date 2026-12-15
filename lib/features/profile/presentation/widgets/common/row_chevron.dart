import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../generated/l10n.dart';

/// Arrow at the end of a settings row (points to the end side).
class RowChevron extends StatelessWidget {
  const RowChevron({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AppSizes.iconMd * 0.83;

    return Transform.flip(
      flipX: S.current.localeee == 'en',
      child: SvgPicture.asset(
        AssetRes.profileRowChevronIcon,
        width: size,
        height: size,
        colorFilter:
            ColorFilter.mode(context.colors.textPrimary, BlendMode.srcIn),
      ),
    );
  }
}
