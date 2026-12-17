import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/enums/general_status.dart';
import '../../../../../core/utils/usecases/base_usecase.dart';
import '../../../../details_and_edit_for_requests/domain/use_cases/approve_request_use_case.dart';
import '../../../domain/entities/needs_attention.dart';
import '../../../domain/entities/needs_attention_item.dart';
import '../../../domain/use_cases/get_needs_attention_use_case.dart';

part 'needs_attention_state.dart';

/// Home "Needs your attention": loads GET /NeedsAttention and approves /
/// rejects items with PUT /Request/status/{requestId}.
class NeedsAttentionCubit extends Cubit<NeedsAttentionState> {
  final GetNeedsAttentionUseCase _getNeedsAttentionUseCase;
  final ApproveRequestUseCase _approveRequestUseCase;

  /// Refetches when the app comes back to the foreground, so items handled
  /// elsewhere (web, another device) disappear.
  late final AppLifecycleListener _lifecycleListener;

  /// Status codes the backend expects
  static const int _approveCode = 6;
  static const int _rejectCode = 8;

  NeedsAttentionCubit(
    this._getNeedsAttentionUseCase,
    this._approveRequestUseCase,
  ) : super(const NeedsAttentionState()) {
    _lifecycleListener = AppLifecycleListener(onResume: refresh);
    load();
  }

  /// First load: shows the loading skeleton
  Future<void> load() async {
    emit(state.copyWith(status: GeneralStatus.loading));
    await _fetch();
  }

  /// Silent refetch: keeps the current cards on screen while loading
  Future<void> refresh() => _fetch();

  Future<void> _fetch() async {
    final result = await _getNeedsAttentionUseCase.call(params: NoParams());
    if (isClosed) return;
    result.fold(
      (failure) {
        // Keep the old cards if we already have some
        if (state.data == null) {
          emit(state.copyWith(status: GeneralStatus.error));
        }
      },
      (data) => emit(state.copyWith(status: GeneralStatus.success, data: data)),
    );
  }

  Future<void> approve(NeedsAttentionItem item) =>
      _decide(item, approve: true, comment: '');

  /// [reason] goes to the backend as the comment
  Future<void> reject(NeedsAttentionItem item, {required String reason}) =>
      _decide(item, approve: false, comment: reason);

  Future<void> _decide(
    NeedsAttentionItem item, {
    required bool approve,
    required String comment,
  }) async {
    if (state.actingRequestId != null) return;
    emit(state.copyWith(actingRequestId: item.requestId));

    final result = await _approveRequestUseCase.call(
      params: AcceptRequestParams(
        id: item.requestId,
        statusCode: approve ? _approveCode : _rejectCode,
        comment: comment,
      ),
    );
    if (isClosed) return;

    result.fold(
      (failure) => emit(state.copyWith(
        clearActingRequest: true,
        actionResult: NeedsAttentionActionResult.failed,
        actionMessage: failure.message,
      )),
      (_) {
        // The item leaves the list once handled: drop it now, then refetch
        final current = state.data;
        final remaining = current?.items
                .where((element) => element.requestId != item.requestId)
                .toList() ??
            const <NeedsAttentionItem>[];
        emit(state.copyWith(
          clearActingRequest: true,
          data: NeedsAttention(
            totalCount: remaining.length,
            items: remaining,
          ),
          actionResult: approve
              ? NeedsAttentionActionResult.approved
              : NeedsAttentionActionResult.rejected,
        ));
        refresh();
      },
    );

    // One-shot result: reset so the next action is reported again
    if (!isClosed) {
      emit(state.copyWith(actionResult: NeedsAttentionActionResult.none));
    }
  }

  @override
  Future<void> close() {
    _lifecycleListener.dispose();
    return super.close();
  }
}
