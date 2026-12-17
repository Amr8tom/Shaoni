import 'package:flutter/material.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';

/// Light grey card: leading icon / initials, title + subtitle, trailing actions.
class AttentionRequestCard extends StatelessWidget {
  const AttentionRequestCard({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.onTap,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final Widget trailing;

  /// Opens the request (null = not tappable)
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final radius = BorderRadius.circular(AppSizes.borderRadiusCard);

    return Material(
      color: ColorRes.surfaceLight,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: _content(textTheme),
      ),
    );
  }

  Widget _content(TextTheme textTheme) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.padding,
        vertical: AppSizes.padding * 1.1,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusCard),
        border: Border.all(color: ColorRes.borderLight),
      ),
      child: Row(
        children: [
          leading,
          const Sizer(width: 12),

          /// Title + subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: ColorRes.realBlack,
                    fontSize: AppSizes.iconXs,
                  ),
                ),
                const Sizer(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: ColorRes.textNavy.withValues(alpha: 0.6),
                    fontSize: AppSizes.iconXs * 0.83,
                  ),
                ),
              ],
            ),
          ),
          const Sizer(width: 8),

          /// Actions (approve / reject or edit)
          trailing,
        ],
      ),
    );
  }
}
