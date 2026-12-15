import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../generated/l10n.dart';
import '../controllers/services_cubit.dart';

/// Grey rounded search field that filters the services list locally.
class ServicesSearchField extends StatelessWidget {
  const ServicesSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ServicesCubit>();
    final hasText = context.select(
      (ServicesCubit cubit) => cubit.state.searchText.isNotEmpty,
    );
    final iconSize = AppSizes.iconMd * 0.83;

    return Container(
      height: AppSizes.searchFieldHeight,
      padding: EdgeInsets.symmetric(horizontal: AppSizes.padding),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          /// Search icon
          SvgPicture.asset(
            AssetRes.servicesSearchIcon,
            width: iconSize,
            height: iconSize,
          ),

          /// Text field
          Expanded(
            child: TextField(
              controller: cubit.searchController,
              onChanged: cubit.search,
              textInputAction: TextInputAction.search,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.colors.textPrimary,
                    fontSize: AppSizes.iconXs,
                  ),
              decoration: InputDecoration(
                hintText: S.current.servicesSearchHint,
                hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                      fontWeight: FontWeight.w500,
                      fontSize: AppSizes.iconXs,
                    ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(horizontal: AppSizes.sm),
              ),
            ),
          ),

          /// Clear button (only when there is text)
          if (hasText)
            GestureDetector(
              onTap: cubit.clearSearch,
              child: SvgPicture.asset(
                AssetRes.homeCloseIcon,
                width: iconSize,
                height: iconSize,
              ),
            ),
        ],
      ),
    );
  }
}
