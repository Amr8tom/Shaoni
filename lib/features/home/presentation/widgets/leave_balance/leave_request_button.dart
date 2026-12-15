import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/service_codes.dart';
import '../../../../../core/routing/service_route_resolver.dart';
import '../../../../../generated/l10n.dart';

/// Glass style "request leave" button at the bottom of the leave balance card.
class LeaveRequestButton extends StatelessWidget {
  const LeaveRequestButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorRes.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        onTap: () => context.pushNamed(
          ServiceRouteResolver.catalogRouteFor(ServiceCode.leave.code),
        ),
        child: Ink(
          height: AppSizes.buttonHeight * 0.85,
          padding: EdgeInsets.symmetric(horizontal: AppSizes.padding),
          decoration: BoxDecoration(
            color: ColorRes.white.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
            border: Border.all(color: ColorRes.white.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              /// Label
              Text(
                S.current.leaveRequest,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: ColorRes.surfaceLight,
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.iconXs,
                    ),
              ),
              const Spacer(),

              /// Arrow points to the end side in both languages
              Transform.flip(
                flipX: S.current.localeee == 'en',
                child: SvgPicture.asset(
                  AssetRes.homeLeaveButtonArrow,
                  width: AppSizes.iconMd * 0.83,
                  height: AppSizes.iconMd * 0.83,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
