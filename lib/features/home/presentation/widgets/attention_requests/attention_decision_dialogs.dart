import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../generated/l10n.dart';

/// Asks before approving, so a stray tap on the check doesn't approve.
Future<bool> showApproveConfirmDialog(
  BuildContext context, {
  required String requestNumber,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: ColorRes.white,
      content: Text(
        S.current.homeAttentionApproveConfirm(requestNumber),
        style: Theme.of(dialogContext).textTheme.bodyLarge,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(
            S.current.cancel,
            style: Theme.of(dialogContext).textTheme.labelSmall,
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            S.current.reviewApprove,
            style: Theme.of(dialogContext)
                .textTheme
                .labelSmall
                ?.copyWith(color: ColorRes.primary),
          ),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// Asks for the rejection reason. Returns null when cancelled.
Future<String?> showRejectReasonDialog(BuildContext context) async {
  final controller = TextEditingController();

  final reason = await showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: ColorRes.white,
      title: Text(
        S.current.rejectReasons,
        style: Theme.of(dialogContext).textTheme.bodyLarge,
      ),
      content: TextField(
        controller: controller,
        maxLines: 3,
        autofocus: true,
        decoration: InputDecoration(
          hintText: S.current.rejectReasons,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(
            S.current.cancel,
            style: Theme.of(dialogContext).textTheme.labelSmall,
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(controller.text),
          child: Text(
            S.current.reviewReject,
            style: Theme.of(dialogContext)
                .textTheme
                .labelSmall
                ?.copyWith(color: ColorRes.rejectedRed),
          ),
        ),
      ],
    ),
  );

  // Not disposed here: the field is still on screen during the dialog's
  // closing animation. It has no listeners, so it is simply collected.
  return reason?.trim();
}
