import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/service_codes.dart';
import '../../../../../generated/l10n.dart';
import '../../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../common/home_section_header.dart';
import 'quick_service_item.dart';

/// "Quick services" title + horizontal list of the most used services.
class QuickServicesSection extends StatelessWidget {
  const QuickServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      QuickServiceItem(
        title: S.current.homeProductRequest,
        iconPath: AssetRes.homeProductRequestIcon,
        serviceCode: ServiceCode.productRequest,
      ),
      QuickServiceItem(
        title: S.current.leaveRequest,
        iconPath: AssetRes.homeLeaveIcon,
        serviceCode: ServiceCode.leave,
      ),
      QuickServiceItem(
        title: S.current.homeAttendanceProof,
        iconPath: AssetRes.homeFingerprintIcon,
        serviceCode: ServiceCode.attendanceUpdate,
      ),
      QuickServiceItem(
        title: S.current.homeExitPermission,
        iconPath: AssetRes.homeExitPermissionIcon,
        serviceCode: ServiceCode.exitPermission,
      ),
      QuickServiceItem(
        title: S.current.homeCarPermission,
        iconPath: AssetRes.homeCarPermissionIcon,
        serviceCode: ServiceCode.carPermission,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// Title + show all (opens the services tab)
        HomeSectionHeader(
          title: S.current.homeQuickServices,
          onShowAll: () => context.read<NavigationCubit>().changeIndex(1),
        ),
        const Sizer(height: 20),

        /// Services list (scrolls edge to edge like the design)
        SizedBox(
          /// Room for a 2 line title (long English names)
          height: AppSizes.quickServiceTileSize * 1.95,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            itemCount: items.length,
            separatorBuilder: (_, __) => const Sizer(width: 12),
            itemBuilder: (_, index) => items[index],
          ),
        ),
      ],
    );
  }
}
