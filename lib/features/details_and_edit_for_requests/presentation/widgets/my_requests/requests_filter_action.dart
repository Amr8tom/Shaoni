import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/widgets/appbar/app_bar_icon_button.dart';
import '../../../../../common/widgets/sheets/default_bottom_sheet/default_bottom_sheet_widget.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../controller/my_requests_cubit.dart';
import '../filter_bottom_sheet.dart';

/// "My requests" app bar action: opens the filter sheet, dot when filtered.
class RequestsFilterAction extends StatelessWidget {
  const RequestsFilterAction({super.key});

  @override
  Widget build(BuildContext context) {
    final isFiltered = context.select(
      (MyRequestsCubit cubit) => cubit.state.selectedServiceCode != null,
    );

    return AppBarIconButton(
      iconPath: AssetRes.appBarFilterIcon,
      showDot: isFiltered,
      onTap: () {
        final cubit = context.read<MyRequestsCubit>();
        showDBottomSheet(
          context: context,
          body: BlocProvider.value(
            value: cubit,
            child: const FilterBottomSheet(),
          ),
        );
      },
    );
  }
}
