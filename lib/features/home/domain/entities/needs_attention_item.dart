import 'package:equatable/equatable.dart';

import '../../../../generated/l10n.dart';
import '../../../details_and_edit_for_requests/domain/entities/current_status.dart';
import '../../../details_and_edit_for_requests/domain/entities/elapsed_time.dart';
import '../../../services/domain/entity/service.dart';

/// Why the item is in "Needs your attention" (`type` from the API).
enum NeedsAttentionType {
  managerApproval('manager_approval'),
  alternativeEmployeeApproval('alternative_employee_approval'),
  kafeelApproval('kafeel_approval'),
  returnedForEdit('returned_for_edit'),
  unknown('');

  const NeedsAttentionType(this.apiValue);

  final String apiValue;

  static NeedsAttentionType fromApi(String? value) =>
      NeedsAttentionType.values.firstWhere(
        (type) => type.apiValue == value,
        orElse: () => NeedsAttentionType.unknown,
      );
}

/// One card in "Needs your attention" (GET /NeedsAttention `items[]`).
class NeedsAttentionItem extends Equatable {
  final NeedsAttentionType type;

  /// Local request id: used for approve / reject and to open the details
  final int requestId;
  final String? requestNumber;
  final String? titleAr;
  final String? titleEn;
  final String? subtitleAr;
  final String? subtitleEn;

  /// `nameAr` / `nameEn` hold the Odoo model code (e.g. hr.exit.permission),
  /// the same as the other request lists
  final Service? service;
  final String? serviceDisplayNameAr;
  final String? serviceDisplayNameEn;
  final CurrentStatus? currentStatus;
  final String? requesterNameAr;
  final String? requesterNameEn;
  final String? requesterInitials;

  /// Reason it was returned (returned_for_edit only)
  final String? comment;

  /// approve / reject / edit / view
  final List<String> allowedActions;
  final String? createdAt;
  final ElapsedTime? elapsedTime;

  const NeedsAttentionItem({
    required this.type,
    required this.requestId,
    this.requestNumber,
    this.titleAr,
    this.titleEn,
    this.subtitleAr,
    this.subtitleEn,
    this.service,
    this.serviceDisplayNameAr,
    this.serviceDisplayNameEn,
    this.currentStatus,
    this.requesterNameAr,
    this.requesterNameEn,
    this.requesterInitials,
    this.comment,
    this.allowedActions = const [],
    this.createdAt,
    this.elapsedTime,
  });

  bool get _isEn => S.current.localeee == 'en';

  String get title => ((_isEn ? titleEn : titleAr) ?? '').trim();

  String get subtitle => ((_isEn ? subtitleEn : subtitleAr) ?? '').trim();

  String get serviceDisplayName =>
      ((_isEn ? serviceDisplayNameEn : serviceDisplayNameAr) ?? '').trim();

  String get requesterName =>
      ((_isEn ? requesterNameEn : requesterNameAr) ?? '').trim();

  bool get canApprove => allowedActions.contains('approve');

  bool get canReject => allowedActions.contains('reject');

  bool get canEdit => allowedActions.contains('edit');

  bool get canView => allowedActions.contains('view');

  @override
  List<Object?> get props => [
        type,
        requestId,
        requestNumber,
        titleAr,
        titleEn,
        subtitleAr,
        subtitleEn,
        service,
        serviceDisplayNameAr,
        serviceDisplayNameEn,
        currentStatus,
        requesterNameAr,
        requesterNameEn,
        requesterInitials,
        comment,
        allowedActions,
        createdAt,
        elapsedTime,
      ];
}
