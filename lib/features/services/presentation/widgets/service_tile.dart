import 'package:flutter/material.dart';
import 'package:shaoni/core/utils/helpers/service_display_name.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/routing/service_route_resolver.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entity/service.dart';
import 'service_favourite_star.dart';
import 'service_tile_icon.dart';

/// White service card: icon, favourite star, name, subtitle and duration.
/// Opens the service screen.
class ServiceTile extends StatelessWidget {
  const ServiceTile({super.key, required this.service});

  final Service service;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final title = serviceDisplayName(
      nameAr: service.nameAr,
      nameEn: service.nameEn,
      code: service.code,
    );
    final radius = BorderRadius.circular(AppSizes.borderRadiusCard);
    final greyStyle = textTheme.bodySmall?.copyWith(
      color: context.colors.textSecondary,
      fontWeight: FontWeight.w500,
      fontSize: AppSizes.fontSizeTiny,
    );

    return Material(
      color: context.colors.background,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: () => context.pushNamed(
          ServiceRouteResolver.catalogRouteFor(service.nameEn),
        ),
        child: Ink(
          /// Figma: 10 on top and sides, ~21 under the duration line
          padding: EdgeInsets.fromLTRB(
            AppSizes.iconPadding,
            AppSizes.iconPadding,
            AppSizes.iconPadding,
            AppSizes.screenPadding,
          ),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: context.colors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Service icon + favourite star on the other side
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ServiceTileIcon(serviceCode: service.nameEn),
                  const Spacer(),
                  ServiceFavouriteStar(service: service),
                ],
              ),
              const Sizer(height: 7),

              /// Service name
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.iconXs,
                  height: 1.4,
                ),
              ),

              /// Fixed subtitle
              Text(
                S.current.serviceCardSubtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: greyStyle,
              ),
              const Spacer(),

              /// Fixed duration
              Text(S.current.serviceCardDuration, style: greyStyle),
            ],
          ),
        ),
      ),
    );
  }
}
