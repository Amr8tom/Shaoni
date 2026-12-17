import 'package:flutter/material.dart';
import 'package:shaoni/common/widgets/sized_boxes/sizer.dart';
import 'package:shaoni/core/constants/app_sizes.dart';
import 'package:shaoni/core/constants/colors.dart';
import 'package:shaoni/features/details_and_edit_for_requests/domain/entities/current_status.dart';
import 'package:shaoni/features/details_and_edit_for_requests/domain/entities/history.dart';
import 'package:shaoni/features/details_and_edit_for_requests/domain/entities/status.dart';

import '../../../../generated/l10n.dart';
import '../helpers/request_stages_builder.dart';
import 'stages/approval_path_header.dart';
import 'stages/approval_stage_row.dart';
import 'stages/request_status_banner.dart';

/// Request stages (new design): current status banner + approval path.
/// Uses the same API data as before (current status, service workflow,
/// server status names) plus the request histories for "who · when".
class RequestStageCard extends StatelessWidget {
  final CurrentStatus? status;
  final String serviceType;

  /// Server workflow statuses for this service (names shown on the website)
  final List<Status>? serviceStatuses;

  /// Request histories from the details API
  final List<History>? histories;

  /// Shown under the status name: "number · request type"
  final String orderNumber;
  final String serviceName;

  const RequestStageCard({
    super.key,
    required this.status,
    required this.serviceType,
    this.serviceStatuses,
    this.histories,
    this.orderNumber = '',
    this.serviceName = '',
  });

  bool get _isAr => S.current.localeee != 'en';

  @override
  Widget build(BuildContext context) {
    if (status == null) return const SizedBox.shrink();

    final builder = RequestStagesBuilder(
      status: status!,
      serviceCode: serviceType,
      serviceStatuses: serviceStatuses,
      histories: histories,
    );
    final steps = builder.build();
    final done = steps.where((s) => s.state == StageStepState.done).length;
    final bool isFinished =
        !builder.isStopped && steps.isNotEmpty && done == steps.length;

    final Color color = builder.isStopped
        ? ColorRes.rejectedRed
        : isFinished
            ? ColorRes.primary
            : ColorRes.pendingOrange;
    final String pillLabel = builder.isStopped
        ? S.current.stageRejected
        : isFinished
            ? S.current.completed
            : S.current.pending;
    final String statusName = (_isAr
            ? (status!.nameAr ?? status!.nameEn)
            : (status!.nameEn ?? status!.nameAr)) ??
        '';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.padding),
      child: Container(
        padding: EdgeInsets.all(AppSizes.padding),
        decoration: BoxDecoration(
          color: ColorRes.white,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusCard),
          border: Border.all(color: ColorRes.borderLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RequestStatusBanner(
              statusName: statusName,
              subtitle: [orderNumber, serviceName]
                  .where((s) => s.trim().isNotEmpty)
                  .join(' · '),
              pillLabel: pillLabel,
              color: color,
            ),
            const Sizer(height: 18),
            ApprovalPathHeader(done: done, total: builder.path.length),
            const Sizer(height: 22),
            for (var i = 0; i < steps.length; i++)
              ApprovalStageRow(step: steps[i], isLast: i == steps.length - 1),
          ],
        ),
      ),
    );
  }
}
