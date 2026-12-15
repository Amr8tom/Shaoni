import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../generated/l10n.dart';
import '../../controller/my_requests_cubit.dart';

/// Searches the loaded requests by request number or service name.
class RequestsSearchField extends StatelessWidget {
  const RequestsSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyRequestsCubit>();
    final hasText = context.select(
      (MyRequestsCubit cubit) => cubit.state.searchText.isNotEmpty,
    );
    final iconSize = AppSizes.iconMd * 0.83;
    final textStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: context.colors.textPrimary,
          fontSize: AppSizes.iconXs,
        );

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
          SvgPicture.asset(
            AssetRes.servicesSearchIcon,
            width: iconSize,
            height: iconSize,
          ),
          Expanded(
            child: TextField(
              controller: cubit.searchController,
              onChanged: cubit.search,
              autofocus: true,
              textInputAction: TextInputAction.search,
              style: textStyle,
              decoration: InputDecoration(
                hintText: S.current.ordersSearchHint,
                hintStyle: textStyle?.copyWith(
                  color: context.colors.textSecondary,
                  fontWeight: FontWeight.w500,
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
