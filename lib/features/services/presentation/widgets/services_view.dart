import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../controllers/services_cubit.dart';
import 'services_category_chips.dart';
import 'services_count_row.dart';
import 'services_grid.dart';
import 'services_search_field.dart';

/// Services tab body: search, category chips, count and services grid.
/// The header is the `DHeaderAppBar` set by the navigation screen.
class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontal = EdgeInsets.symmetric(horizontal: AppSizes.screenPadding);

    return ColoredBox(
      color: context.colors.background,
      child: RefreshIndicator(
        color: context.colors.primary,
        onRefresh: () => context.read<ServicesCubit>().getAllServices(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Sizer(height: 16),

              /// Search
              Padding(padding: horizontal, child: const ServicesSearchField()),
              const Sizer(height: 15),

              /// Category chips (scroll edge to edge)
              const ServicesCategoryChips(),
              const Sizer(height: 20),

              /// Count + grid
              Padding(
                padding: horizontal,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ServicesCountRow(),
                    Sizer(height: 14),
                    ServicesGrid(),
                  ],
                ),
              ),

              /// Room for the floating navigation bar
              const Sizer(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}
