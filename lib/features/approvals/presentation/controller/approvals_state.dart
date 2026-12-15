part of 'approvals_cubit.dart';

/// Tabs of the approvals screen
enum ApprovalsTab { pending, decided }

final class ApprovalsState extends Equatable {
  final GeneralStatus status;
  final List<ApprovalRequest> pending;
  final List<ApprovalRequest> decided;
  final ApprovalsTab selectedTab;

  const ApprovalsState({
    this.status = GeneralStatus.initialized,
    this.pending = const [],
    this.decided = const [],
    this.selectedTab = ApprovalsTab.pending,
  });

  /// Requests of the selected tab
  List<ApprovalRequest> get visibleRequests =>
      selectedTab == ApprovalsTab.pending ? pending : decided;

  ApprovalsState copyWith({
    GeneralStatus? status,
    List<ApprovalRequest>? pending,
    List<ApprovalRequest>? decided,
    ApprovalsTab? selectedTab,
  }) {
    return ApprovalsState(
      status: status ?? this.status,
      pending: pending ?? this.pending,
      decided: decided ?? this.decided,
      selectedTab: selectedTab ?? this.selectedTab,
    );
  }

  @override
  List<Object?> get props => [status, pending, decided, selectedTab];
}
