import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/helpers/form_validation.dart';
import '../../../../../generated/l10n.dart';

/// Bottom bar of the request forms (new design): green "send request" button
/// with an arrow + the small red delete button. Same actions as before.
class CreateDeleteButtons extends StatelessWidget {
  final VoidCallback? deleteTab;
  final VoidCallback? createTab;

  const CreateDeleteButtons({super.key, this.deleteTab, this.createTab});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.borderRadiusCard);
    final height = AppSizes.actionButtonHeight;

    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        color: ColorRes.white,
        padding: EdgeInsets.only(
          top: AppSizes.padding,
          bottom: AppSizes.padding * 2,
        ),
        child: Row(
          children: [
            /// Send (validates first, scrolls to the first error)
            Expanded(
              child: Material(
                color: ColorRes.primary,
                borderRadius: radius,
                child: InkWell(
                  borderRadius: radius,
                  onTap: createTab == null
                      ? null
                      : () {
                          if (validateAndScrollToError(context)) createTab!();
                        },
                  child: SizedBox(
                    height: height,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          S.current.submitRequest,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: ColorRes.white,
                                    fontSize: AppSizes.iconSm * 0.875,
                                  ),
                        ),
                        const Sizer(width: 10),

                        /// Arrow points forward in both languages
                        Transform.flip(
                          flipX: S.current.localeee == 'en',
                          child: SvgPicture.asset(
                            AssetRes.formSubmitArrowIcon,
                            width: AppSizes.iconMd * 0.83,
                            height: AppSizes.iconMd * 0.83,
                            colorFilter: const ColorFilter.mode(
                              ColorRes.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const Sizer(width: 12),

            /// Delete
            Material(
              color: ColorRes.rejectedRed.withValues(alpha: 0.1),
              borderRadius: radius,
              child: InkWell(
                borderRadius: radius,
                onTap: deleteTab,
                child: Container(
                  width: height,
                  height: height,
                  padding: EdgeInsets.all(AppSizes.iconPadding * 1.1),
                  decoration: BoxDecoration(
                    borderRadius: radius,
                    border: Border.all(color: ColorRes.rejectedRed),
                  ),
                  child: Image.asset(
                    AssetRes.trashIcon,
                    color: ColorRes.rejectedRed,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
