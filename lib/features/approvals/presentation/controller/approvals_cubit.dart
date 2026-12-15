import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/enums/general_status.dart';
import '../../../../core/utils/usecases/base_usecase.dart';
import '../../domain/entities/approval_request.dart';
import '../../domain/use_cases/get_decided_approvals_use_case.dart';
import '../../domain/use_cases/get_pending_approvals_use_case.dart';

part 'approvals_state.dart';

class ApprovalsCubit extends Cubit<ApprovalsState> {
  final GetPendingApprovalsUseCase _getPendingApprovalsUseCase;
  final GetDecidedApprovalsUseCase _getDecidedApprovalsUseCase;

  ApprovalsCubit(
    this._getPendingApprovalsUseCase,
    this._getDecidedApprovalsUseCase,
  ) : super(const ApprovalsState()) {
    getApprovals();
  }

  /// Loads pending and decided approvals
  Future<void> getApprovals() async {
    emit(state.copyWith(status: GeneralStatus.loading));

    final pending = await _getPendingApprovalsUseCase(params: NoParams());
    final decided = await _getDecidedApprovalsUseCase(params: NoParams());
    if (isClosed) return;

    pending.fold(
      (failure) => emit(state.copyWith(status: GeneralStatus.error)),
      (pendingList) => emit(state.copyWith(
        status: GeneralStatus.success,
        pending: pendingList,
        decided: decided.getOrElse(() => const []),
      )),
    );
  }

  /// Switch between "awaiting decision" and "decided"
  void selectTab(ApprovalsTab tab) => emit(state.copyWith(selectedTab: tab));
}
