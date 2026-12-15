import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/chips/app_choice_chip.dart';
import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../domain/entity/services_category.dart';
import '../controllers/services_cubit.dart';
import '../helpers/services_category_title.dart';

/// Horizontal list of category chips ("All" + the old service categories).
class ServicesCategoryChips extends StatelessWidget {
  const ServicesCategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final selected = context.select(
      (ServicesCubit cubit) => cubit.state.selectedCategory,
    );

    return SizedBox(
      height: AppSizes.chipHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
        itemCount: ServicesCategory.values.length,
        separatorBuilder: (context, index) => const Sizer(width: 10),
        itemBuilder: (context, index) {
          final category = ServicesCategory.values[index];
          return AppChoiceChip(
            title: category.title,
            isSelected: category == selected,
            onTap: () => context.read<ServicesCubit>().selectCategory(category),
          );
        },
      ),
    );
  }
}
