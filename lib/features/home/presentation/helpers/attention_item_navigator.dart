import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';
import 'package:shaoni/core/utils/helpers/service_display_name.dart';

import '../../../../core/routing/route_names.dart';
import '../../../../core/routing/service_route_resolver.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/needs_attention_item.dart';

/// Opens a "Needs your attention" item: the request details screen (view)
/// or the service's update form (returned for edit).
class AttentionItemNavigator {
  const AttentionItemNavigator._();

  /// Request details, with the same arguments the request lists send
  static void openDetails(BuildContext context, NeedsAttentionItem item) {
    final isEn = S.current.localeee == 'en';
    final createdAt = item.createdAt ?? '';

    context.pushNamed(
      DRoutesName.requestDetailsRoute,
      arguments: {
        'id': item.requestId,
        'en_status': item.currentStatus?.nameEn ?? '',
        'status': isEn
            ? item.currentStatus?.nameEn ?? ''
            : item.currentStatus?.nameAr ?? '',
        'currentStatus': item.currentStatus,
        'orderNumber': item.requestNumber ?? '',
        'date': createdAt.length >= 10 ? createdAt.substring(0, 10) : '',
        'serviceName': item.serviceDisplayName.isNotEmpty
            ? item.serviceDisplayName
            : serviceDisplayName(
                nameAr: item.service?.nameAr,
                nameEn: item.service?.nameEn,
                code: item.service?.code,
              ),
        // The details screen picks the widget by the Odoo model code
        'serviceCode': item.service?.nameEn ?? '',
        'leavesAttachment': S.current.noData,
        'requestID': item.requestId.toString(),
        'isManager': item.type == NeedsAttentionType.managerApproval,
        'isKafeel': item.type == NeedsAttentionType.kafeelApproval,
        'isEmployeeRequest': item.type == NeedsAttentionType.returnedForEdit,
      },
    );
  }

  /// The update form of the request's service (returned for edit)
  static void openEdit(BuildContext context, NeedsAttentionItem item) {
    context.pushNamed(
      ServiceRouteResolver.updateRouteFor(item.service?.nameEn ?? ''),
      arguments: {'requestId': item.requestId},
    );
  }
}
