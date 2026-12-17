import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../domain/entity/service.dart';
import '../controllers/services_cubit.dart';

/// Star in the corner of a service card: gold when it's a favourite.
class ServiceFavouriteStar extends StatelessWidget {
  const ServiceFavouriteStar({super.key, required this.service});

  final Service service;

  @override
  Widget build(BuildContext context) {
    final isFavourite = context.select(
      (ServicesCubit cubit) => cubit.state.isFavourite(service),
    );
    final size = AppSizes.iconMd * 0.8;

    return GestureDetector(
      /// Own tap so it doesn't open the service
      behavior: HitTestBehavior.opaque,
      onTap: () => context.read<ServicesCubit>().toggleFavourite(service),
      child: Padding(
        padding: EdgeInsets.all(AppSizes.xs),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: SvgPicture.asset(
            isFavourite
                ? AssetRes.serviceStarFilledIcon
                : AssetRes.serviceStarOutlineIcon,
            key: ValueKey(isFavourite),
            width: size,
            height: size,
          ),
        ),
      ),
    );
  }
}
