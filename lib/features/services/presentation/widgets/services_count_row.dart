import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../generated/l10n.dart';
import '../controllers/services_cubit.dart';
import 'services_favourites_filter.dart';

/// "N services" + favourites filter above the grid.
class ServicesCountRow extends StatelessWidget {
  const ServicesCountRow({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select(
      (ServicesCubit cubit) => cubit.state.filteredServices.length,
    );

    return Row(
      children: [
        Text(
          '$count ${S.current.servicesCount}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: context.colors.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: AppSizes.iconXs,
              ),
        ),
        const Spacer(),

        /// Favourites filter
        const ServicesFavouritesFilter(),
      ],
    );
  }
}
