part of 'needs_attention_cubit.dart';

/// Result of the last approve / reject, shown once as a SnackBar
enum NeedsAttentionActionResult { none, approved, rejected, failed }

final class NeedsAttentionState extends Equatable {
  final GeneralStatus status;
  final NeedsAttention? data;

  /// The request being approved / rejected right now (shows a spinner)
  final int? actingRequestId;
  final NeedsAttentionActionResult actionResult;
  final String? actionMessage;

  const NeedsAttentionState({
    this.status = GeneralStatus.initialized,
    this.data,
    this.actingRequestId,
    this.actionResult = NeedsAttentionActionResult.none,
    this.actionMessage,
  });

  List<NeedsAttentionItem> get items => data?.items ?? const [];

  int get totalCount => data?.totalCount ?? 0;

  NeedsAttentionState copyWith({
    GeneralStatus? status,
    NeedsAttention? data,
    int? actingRequestId,
    bool clearActingRequest = false,
    NeedsAttentionActionResult? actionResult,
    String? actionMessage,
  }) {
    return NeedsAttentionState(
      status: status ?? this.status,
      data: data ?? this.data,
      actingRequestId:
          clearActingRequest ? null : actingRequestId ?? this.actingRequestId,
      actionResult: actionResult ?? this.actionResult,
      actionMessage: actionMessage,
    );
  }

  @override
  List<Object?> get props =>
      [status, data, actingRequestId, actionResult, actionMessage];
}
