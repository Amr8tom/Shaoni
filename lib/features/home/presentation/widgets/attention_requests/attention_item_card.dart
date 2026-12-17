import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/needs_attention_item.dart';
import '../../controller/needs_attention/needs_attention_cubit.dart';
import '../../helpers/attention_item_navigator.dart';
import '../common/request_service_icon.dart';
import 'attention_actions.dart';
import 'attention_decision_dialogs.dart';
import 'attention_request_card.dart';
import 'requester_initials.dart';

/// One "Needs your attention" item from the API:
/// - approvals (manager / replacement employee / kafeel): initials + ✓ / ✕
/// - returned for edit: returned icon + "Edit"
class AttentionItemCard extends StatelessWidget {
  const AttentionItemCard(
      {super.key, required this.item, this.isActing = false});

  final NeedsAttentionItem item;

  /// true while this item is being approved / rejected
  final bool isActing;

  bool get _isReturned => item.type == NeedsAttentionType.returnedForEdit;

  @override
  Widget build(BuildContext context) {
    return AttentionRequestCard(
      leading: _isReturned
          ? const RequestServiceIcon(
              service: null,
              backgroundColor: ColorRes.peachLight,
              iconPath: AssetRes.homeReturnedIcon,
            )
          : RequesterInitials(
              name: item.requesterName,
              initials: item.requesterInitials,
            ),
      title: item.title.isNotEmpty ? item.title : item.serviceDisplayName,
      subtitle: _subtitle(),
      trailing: _trailing(context),
      onTap: item.canView
          ? () => AttentionItemNavigator.openDetails(context, item)
          : null,
    );
  }

  /// "Cover 2026-11-13 - 2026-11-14 · 6d 6h 2m"; returned items also show
  /// the reason they were sent back
  String _subtitle() {
    final parts = [
      item.subtitle.isNotEmpty ? item.subtitle : item.requestNumber ?? '',
      if (_isReturned) item.comment?.trim() ?? '',
      item.elapsedTime?.text ?? '',
    ];
    return parts.where((part) => part.isNotEmpty).join(' · ');
  }

  Widget _trailing(BuildContext context) {
    if (isActing) {
      return SizedBox(
        width: AppSizes.iconMd,
        height: AppSizes.iconMd,
        child: const CircularProgressIndicator(strokeWidth: 2),
      );
    }
    if (item.canApprove || item.canReject) {
      return ApproveRejectActions(
        onApprove: item.canApprove ? () => _approve(context) : null,
        onReject: item.canReject ? () => _reject(context) : null,
      );
    }
    if (item.canEdit) {
      return EditRequestAction(
        onTap: () => AttentionItemNavigator.openEdit(context, item),
      );
    }
    return const SizedBox.shrink();
  }

  Future<void> _approve(BuildContext context) async {
    final cubit = context.read<NeedsAttentionCubit>();
    final confirmed = await showApproveConfirmDialog(
      context,
      requestNumber: item.requestNumber ?? '',
    );
    if (confirmed) cubit.approve(item);
  }

  Future<void> _reject(BuildContext context) async {
    final cubit = context.read<NeedsAttentionCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final reason = await showRejectReasonDialog(context);
    if (reason == null) return;
    if (reason.isEmpty) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(S.current.homeAttentionReasonRequired),
          backgroundColor: ColorRes.staticRedColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    cubit.reject(item, reason: reason);
  }
}
