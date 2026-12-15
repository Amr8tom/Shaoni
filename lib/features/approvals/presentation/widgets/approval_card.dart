import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/approval_request.dart';
import 'approval_conflict_note.dart';
import 'approval_employee_header.dart';
import 'approval_request_info.dart';

/// Approval card: employee header, divider, request info and optional note.
class ApprovalCard extends StatelessWidget {
  const ApprovalCard({super.key, required this.request});

  final ApprovalRequest request;

  @override
  Widget build(BuildContext context) {
    final note = S.current.localeee == 'en'
        ? request.conflictNoteEn
        : request.conflictNoteAr;

    return Container(
      padding: EdgeInsets.all(AppSizes.screenPadding),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusCard),
        border: Border.all(color: context.colors.border),
      ),
      child: Column(
        children: [
          ApprovalEmployeeHeader(request: request),
          const Sizer(height: 18),
          Divider(height: 1, color: context.colors.border),
          const Sizer(height: 11),
          ApprovalRequestInfo(request: request),
          if (note != null) ...[
            const Sizer(height: 15),
            ApprovalConflictNote(note: note),
          ],
        ],
      ),
    );
  }
}
