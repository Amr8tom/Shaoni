import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/extensions/theme_extension.dart';
import '../controllers/services_cubit.dart';

/// Star + favourites count: tap to show only the favourite services.
class ServicesFavouritesFilter extends StatelessWidget {
  const ServicesFavouritesFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select(
      (ServicesCubit cubit) => cubit.state.favouriteKeys.length,
    );
    final isOn = context.select(
      (ServicesCubit cubit) => cubit.state.showFavouritesOnly,
    );
    final size = AppSizes.iconMd * 0.8;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: context.read<ServicesCubit>().toggleFavouritesOnly,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            isOn
                ? AssetRes.serviceStarFilledIcon
                : AssetRes.serviceStarOutlineIcon,
            width: size,
            height: size,
          ),
          const Sizer(width: 6),
          Text(
            '$count',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isOn
                      ? context.colors.primary
                      : context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: AppSizes.iconXs,
                ),
          ),
        ],
      ),
    );
  }
}
