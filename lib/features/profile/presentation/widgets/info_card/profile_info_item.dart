import 'package:flutter/material.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/extensions/theme_extension.dart';

/// Small icon + text under the profile card divider (city, nationality).
class ProfileInfoItem extends StatelessWidget {
  const ProfileInfoItem({super.key, required this.icon, required this.text});

  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const Sizer(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: context.colors.textHint,
                fontWeight: FontWeight.w500,
                fontSize: AppSizes.iconXs * 0.83,
              ),
        ),
      ],
    );
  }
}
