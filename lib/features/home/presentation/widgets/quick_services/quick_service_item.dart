import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/service_codes.dart';
import '../../../../../core/routing/service_route_resolver.dart';

/// One quick service tile: mint rounded icon + small title under it.
/// Opens the same screen the services tab opens for this service.
class QuickServiceItem extends StatelessWidget {
  const QuickServiceItem({
    super.key,
    required this.title,
    required this.iconPath,
    required this.serviceCode,
  });

  final String title;
  final String iconPath;
  final ServiceCode serviceCode;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.pushNamed(
        ServiceRouteResolver.catalogRouteFor(serviceCode.code),
      ),
      child: SizedBox(
        width: AppSizes.quickServiceTileSize * 1.35,
        child: Column(
          children: [
            /// Icon tile
            Container(
              width: AppSizes.quickServiceTileSize,
              height: AppSizes.quickServiceTileSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.mint,
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusTile),
              ),
              child: SvgPicture.asset(
                iconPath,
                width: AppSizes.iconMd,
                height: AppSizes.iconMd,
              ),
            ),
            const Sizer(height: 6),

            /// Title
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.colors.textPrimary,
                    fontSize: AppSizes.iconXs * 0.92,
                    height: 1.25,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
