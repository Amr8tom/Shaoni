import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/widgets/appbar/app_bar_icon_button.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../controller/my_requests_cubit.dart';

/// "My requests" app bar action: shows / hides the search field.
class RequestsSearchAction extends StatelessWidget {
  const RequestsSearchAction({super.key});

  @override
  Widget build(BuildContext context) {
    final isOpen = context.select(
      (MyRequestsCubit cubit) => cubit.state.isSearchOpen,
    );

    return AppBarIconButton(
      iconPath: AssetRes.appBarSearchIcon,
      iconColor: isOpen ? context.colors.primary : null,
      onTap: context.read<MyRequestsCubit>().toggleSearch,
    );
  }
}
