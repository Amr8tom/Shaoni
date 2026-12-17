import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/extensions/theme_extension.dart';

/// One status tab: text, mint box with green border when selected,
/// optional small count circle (drafts).
class RequestsStatusTab extends StatelessWidget {
  const RequestsStatusTab({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.count = 0,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final int count;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color =
        isSelected ? context.colors.primary : context.colors.textSecondary;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: AppSizes.langSegmentHeight + 2.h,
            padding: EdgeInsets.symmetric(horizontal: AppSizes.xs * 1.5),
            decoration: BoxDecoration(
              color: isSelected ? context.colors.mint : null,
              borderRadius: BorderRadius.circular(AppSizes.xs * 1.25),
              border: Border.all(
                color: isSelected ? context.colors.primary : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Shrinks a little when the word is long (e.g. "Completed")
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title,
                      maxLines: 1,
                      style: textTheme.bodySmall?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w500,
                        fontSize: AppSizes.iconXs,
                      ),
                    ),
                  ),
                ),
                if (count > 0) ...[
                  const Sizer(width: 6),
                  Container(
                    width: AppSizes.iconSm,
                    height: AppSizes.iconSm,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.colors.mint,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$count',
                      style: textTheme.bodySmall?.copyWith(
                        color: context.colors.primary,
                        fontWeight: FontWeight.w500,
                        fontSize: AppSizes.fontSizeTiny,
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
