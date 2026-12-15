import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/extensions/navigation_extension.dart';
import '../../../../../core/routing/route_names.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/use_cases/approve_request_use_case.dart';
import '../../controller/edit/edit_cubit.dart';
import '../../controller/my_requests_cubit.dart';
import 'review_action_pill.dart';

/// Reviewer (manager / kafeel) buttons: approve, return for edit, reject.
/// Same API calls as before; back to "my requests" when one succeeds.
class RequestReviewActions extends StatelessWidget {
  const RequestReviewActions({
    super.key,
    required this.requestID,
    required this.serviceCode,
  });

  final String requestID;
  final String serviceCode;

  /// Status codes the backend expects
  static const int _approveCode = 6;
  static const int _rejectCode = 8;

  @override
  Widget build(BuildContext context) {
    final isSending = context.select(
      (MyRequestsCubit cubit) => cubit.state.status.isSendRequestLoading,
    );
    final isEditing = context.select(
      (EditCubit cubit) => cubit.state.isLoading,
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<MyRequestsCubit, MyRequestsState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status.isSendRequestSuccess) _backToRequests(context);
          },
        ),
        BlocListener<EditCubit, EditState>(
          listener: (context, state) {
            if (state.isEditRequestLoaded) {
              _showMessage(
                context,
                state.editResponse?.message ?? S.current.success,
                ColorRes.success,
              );
              _backToRequests(context);
            } else if (state.isError) {
              _showMessage(
                context,
                state.errorMessage ?? S.current.notImplementedYet,
                ColorRes.staticRedColor,
              );
            }
          },
        ),
      ],
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
        child: (isSending || isEditing)
            ? const Center(
                child: CircularProgressIndicator(color: ColorRes.primary),
              )
            : Row(
                children: [
                  /// Approve / reject 5 parts, return for edit 6 (longer label)
                  Expanded(
                    flex: 5,
                    child: ReviewActionPill(
                      label: S.current.reviewApprove,
                      iconPath: AssetRes.reviewApproveIcon,
                      style: ReviewActionStyle.approve,
                      onTap: () => _sendDecision(context, _approveCode),
                    ),
                  ),
                  const Sizer(width: 16),
                  Expanded(
                    flex: 6,
                    child: ReviewActionPill(
                      label: S.current.reviewReturnForEdit,
                      iconPath: AssetRes.reviewReturnEditIcon,
                      style: ReviewActionStyle.neutral,
                      onTap: () => _returnForEdit(context),
                    ),
                  ),
                  const Sizer(width: 16),
                  Expanded(
                    flex: 5,
                    child: ReviewActionPill(
                      label: S.current.reviewReject,
                      iconPath: AssetRes.reviewRejectIcon,
                      style: ReviewActionStyle.danger,
                      onTap: () => _sendDecision(context, _rejectCode),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _sendDecision(BuildContext context, int statusCode) {
    final cubit = context.read<MyRequestsCubit>();
    cubit.acceptRequest(
      params: AcceptRequestParams(
        id: int.parse(requestID),
        statusCode: statusCode,
        comment: cubit.commentController.text,
      ),
    );
  }

  /// Sends the request back to the employee; the backend needs a reason
  void _returnForEdit(BuildContext context) {
    final id = int.tryParse(requestID);
    if (id == null) return;

    final editCubit = context.read<EditCubit>();
    if (editCubit.editNotesController.text.trim().isEmpty) {
      _showMessage(
        context,
        S.current.writeAcceptOrRejectReason,
        ColorRes.staticRedColor,
      );
      return;
    }
    editCubit.editRequest(requestId: id, serviceCode: serviceCode);
  }

  void _backToRequests(BuildContext context) {
    context.pushNamedAndRemoveUntil(
      DRoutesName.navigationMenuRoute,
      predicate: (route) => false,
      arguments: const {'initialIndex': 2},
    );
  }

  void _showMessage(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
