import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/service_codes.dart';
import '../../../../services/domain/entity/service.dart';
import '../../../../services/presentation/widgets/all_services/service_visuals.dart';

/// Rounded tinted square with the icon of the request's service.
/// Uses the design icons when we have them, otherwise the services tab icon.
class RequestServiceIcon extends StatelessWidget {
  const RequestServiceIcon({
    super.key,
    required this.service,
    this.backgroundColor,
    this.iconPath,
  });

  final Service? service;

  /// Defaults to the theme mint color
  final Color? backgroundColor;

  /// Forces a specific icon (e.g. the "returned" arrow)
  final String? iconPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.homeIconTileSize,
      height: AppSizes.homeIconTileSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.mint,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
      ),
      child: _icon(),
    );
  }

  Widget _icon() {
    final size = AppSizes.iconMd * 0.83;
    final path = iconPath ?? _designIconFor(_serviceCode());

    if (path != null) {
      final svg = SvgPicture.asset(path, width: size, height: size);

      /// The small exit icon is exported rotated in Figma
      return path == AssetRes.homeExitPermissionSmallIcon
          ? RotatedBox(quarterTurns: 2, child: svg)
          : svg;
    }

    return Icon(
      ServiceVisuals.forCode(service?.code ?? service?.nameEn).icon,
      color: ColorRes.primary,
      size: size,
    );
  }

  ServiceCode? _serviceCode() =>
      ServiceCode.fromCode(service?.code) ??
      ServiceCode.fromCode(service?.nameEn);

  String? _designIconFor(ServiceCode? code) {
    switch (code) {
      case ServiceCode.leave:
      case ServiceCode.leaveReplace:
      case ServiceCode.leaveInterruptionRequest:
        return AssetRes.homeLeaveSmallIcon;
      case ServiceCode.exitPermission:
        return AssetRes.homeExitPermissionSmallIcon;
      case ServiceCode.attendanceUpdate:
        return AssetRes.homeFingerprintSmallIcon;
      default:
        return null;
    }
  }
}
