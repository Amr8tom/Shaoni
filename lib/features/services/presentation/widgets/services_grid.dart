import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/utils/enums/general_status.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entity/service.dart';
import '../controllers/services_cubit.dart';
import 'service_tile.dart';

/// Two column grid of service cards (skeleton while loading).
class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  static const int _skeletonCount = 6;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServicesCubit, ServicesState>(
      builder: (context, state) {
        final isLoading = state.status.isLoading && state.services == null;
        final services = isLoading
            ? List.filled(
                _skeletonCount,
                const Service(nameAr: 'خدمة الموظفين', nameEn: 'Service'),
              )
            : state.filteredServices;

        if (services.isEmpty) return const _NoServices();

        return Skeletonizer(
          enabled: isLoading,
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSizes.screenPadding,
              crossAxisSpacing: AppSizes.screenPadding,
              childAspectRatio: 1, // square cards like the design (165 x 165)
            ),
            itemCount: services.length,
            itemBuilder: (context, index) =>
                ServiceTile(service: services[index]),
          ),
        );
      },
    );
  }
}

/// Message when no service matches the search / category.
class _NoServices extends StatelessWidget {
  const _NoServices();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSizes.xl),
      child: Text(
        S.current.servicesNoResults,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: context.colors.textHint,
              fontSize: AppSizes.iconXs,
            ),
      ),
    );
  }
}
