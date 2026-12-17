import 'package:flutter/material.dart';
import 'package:shaoni/core/utils/helpers/service_display_name.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';

import '../../../../core/routing/route_names.dart';
import '../../../../generated/l10n.dart';
import '../../../navigation/presentation/controllers/navigation_cubit.dart';
import '../../domain/entities/request_with_stage.dart';

/// Opens the request details screen with the same arguments the old
/// my requests / submitted / kafeel lists were sending.
class RequestDetailsNavigator {
  const RequestDetailsNavigator._();

  /// The employee's own request
  static void openEmployeeRequest(BuildContext context, RequestWithStage item) {
    final user = context.read<NavigationCubit>().state.user;
    _open(
      context,
      item,
      isManager: user?.managerId == 0,
      isEmployeeRequest: true,
    );
  }

  /// A request submitted to the manager
  static void openSubmittedRequest(
    BuildContext context,
    RequestWithStage item,
  ) {
    final user = context.read<NavigationCubit>().state.user;
    _open(
      context,
      item,
      isManager: user?.jobTitle == 'manager',
      isKafeel: user?.isKafeel,
      isEmployeeRequest: false,
    );
  }

  /// A request sent to the kafeel
  static void openKafeelRequest(BuildContext context, RequestWithStage item) {
    _open(
      context,
      item,
      isManager: false,
      isKafeel: true,
      isEmployeeRequest: false,
    );
  }

  static void _open(
    BuildContext context,
    RequestWithStage item, {
    required bool isManager,
    required bool isEmployeeRequest,
    bool? isKafeel,
  }) {
    final isEn = S.current.localeee == 'en';
    final exitPermission = item.extraData?.exitPermission;

    context.pushNamed(
      DRoutesName.requestDetailsRoute,
      arguments: {
        'id': item.request?.id ?? '',
        'en_status': item.currentStatus?.nameEn ?? '',
        'status': isEn
            ? item.currentStatus?.nameEn ?? ''
            : item.currentStatus?.nameAr ?? '',
        'currentStatus': item.currentStatus,
        'orderNumber': item.request?.requestNumber ?? '',
        'date': item.request?.createdAt?.substring(0, 10) ?? '',
        'permissionType': exitPermission?.permissionType.toString(),
        'serviceName': serviceDisplayName(
          nameAr: item.service?.nameAr,
          nameEn: item.service?.nameEn,
          code: item.service?.code,
        ),
        'serviceCode': item.service?.nameEn ?? '',
        'numberOfHours': exitPermission?.numberOfHours.toString(),
        'permissionDate': exitPermission?.exitDate?.substring(0, 10) ?? '',
        'leavesAttachment':
            exitPermission?.leavesAttachment ?? S.current.noData,
        'requestID': item.request?.id.toString() ?? '',
        if (isKafeel != null) 'isKafeel': isKafeel,
        'isManager': isManager,
        'isEmployeeRequest': isEmployeeRequest,
      },
    );
  }
}
