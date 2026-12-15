import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';

import '../../../core/constants/app_sizes.dart';

/// Big screen title with an optional small subtitle under it.
class HeaderTitle extends StatelessWidget {
  const HeaderTitle({
    super.key,
    required this.title,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Title
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: context.colors.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: AppSizes.fontSizeLg,
                height: 1.3,
              ),
        ),

        /// Subtitle
        if (subtitle != null)
          Text(
            subtitle!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: context.colors.textHint,
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.iconXs,
                ),
          ),
      ],
    );
  }
}
