import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/service_codes.dart';
import 'all_services/service_visuals.dart';

/// Mint rounded square with the service icon.
/// Uses the design icon when we have one, otherwise the old service icon.
class ServiceTileIcon extends StatelessWidget {
  const ServiceTileIcon({super.key, required this.serviceCode});

  final String? serviceCode;

  @override
  Widget build(BuildContext context) {
    final iconPath = _designIconFor(ServiceCode.fromCode(serviceCode));
    final iconSize = AppSizes.iconSm;

    return Container(
      width: AppSizes.serviceIconTileSize,
      height: AppSizes.serviceIconTileSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.colors.mint,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
      ),
      child: iconPath != null
          ? SvgPicture.asset(iconPath, width: iconSize, height: iconSize)
          : Icon(
              ServiceVisuals.forCode(serviceCode).icon,
              color: context.colors.primary,
              size: iconSize,
            ),
    );
  }

  String? _designIconFor(ServiceCode? code) {
    switch (code) {
      case ServiceCode.productRequest:
        return AssetRes.serviceProductRequestIcon;
      case ServiceCode.scrapRequest:
        return AssetRes.serviceScrapIcon;
      case ServiceCode.leave:
      case ServiceCode.leaveReplace:
      case ServiceCode.leaveInterruptionRequest:
        return AssetRes.serviceLeaveIcon;
      case ServiceCode.outsideWorking:
        return AssetRes.serviceOutsideWorkingIcon;
      case ServiceCode.attendanceUpdate:
        return AssetRes.serviceAttendanceIcon;
      case ServiceCode.exitPermission:
        return AssetRes.serviceExitPermissionIcon;
      case ServiceCode.carPermission:
        return AssetRes.serviceCarPermissionIcon;
      case ServiceCode.startWork:
        return AssetRes.serviceStartWorkIcon;
      case ServiceCode.idRenewalRequest:
        return AssetRes.serviceIdRenewalIcon;
      case ServiceCode.medicalInsuranceUpgrade:
        return AssetRes.serviceMedicalInsuranceIcon;
      case ServiceCode.complaintRequest:
        return AssetRes.serviceComplaintIcon;
      case ServiceCode.experienceCertificate:
        return AssetRes.serviceExperienceCertificateIcon;
      case ServiceCode.salaryTransfer:
      case ServiceCode.loan:
        return AssetRes.serviceSalaryIcon;
      case ServiceCode.visaRequest:
        return AssetRes.serviceVisaIcon;
      case ServiceCode.employeeTicketBooking:
        return AssetRes.serviceTicketIcon;
      case ServiceCode.studyRequest:
      case ServiceCode.trainingRequest:
      case null:
        return null;
    }
  }
}
