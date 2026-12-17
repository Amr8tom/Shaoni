import '../../../details_and_edit_for_requests/data/models/current_status_model.dart';
import '../../../details_and_edit_for_requests/data/models/elapsed_time_model.dart';
import '../../../services/data/model/service_model.dart';
import '../../domain/entities/needs_attention_item.dart';

class NeedsAttentionItemModel extends NeedsAttentionItem {
  const NeedsAttentionItemModel({
    required super.type,
    required super.requestId,
    super.requestNumber,
    super.titleAr,
    super.titleEn,
    super.subtitleAr,
    super.subtitleEn,
    super.service,
    super.serviceDisplayNameAr,
    super.serviceDisplayNameEn,
    super.currentStatus,
    super.requesterNameAr,
    super.requesterNameEn,
    super.requesterInitials,
    super.comment,
    super.allowedActions,
    super.createdAt,
    super.elapsedTime,
  });

  factory NeedsAttentionItemModel.fromJson(Map<String, dynamic> json) {
    final service = json['service'] as Map<String, dynamic>?;
    final status = json['currentStatus'] as Map<String, dynamic>?;
    final requester = json['requester'] as Map<String, dynamic>?;
    final actions = json['allowedActions'];

    return NeedsAttentionItemModel(
      type: NeedsAttentionType.fromApi(json['type'] as String?),
      requestId: (json['requestId'] as num?)?.toInt() ?? 0,
      requestNumber: json['requestNumber'] as String?,
      titleAr: json['titleAr'] as String?,
      titleEn: json['titleEn'] as String?,
      subtitleAr: json['subtitleAr'] as String?,
      subtitleEn: json['subtitleEn'] as String?,
      service: service == null ? null : ServiceModel.fromJson(service),
      serviceDisplayNameAr: service?['displayNameAr'] as String?,
      serviceDisplayNameEn: service?['displayNameEn'] as String?,
      currentStatus:
          status == null ? null : CurrentStatusModel.fromJson(status),
      requesterNameAr: requester?['fullNameAr'] as String?,
      requesterNameEn: requester?['fullNameEn'] as String?,
      requesterInitials: requester?['initials'] as String?,
      comment: json['comment'] as String?,
      allowedActions: actions is List
          ? actions.map((action) => action.toString()).toList()
          : const [],
      createdAt: json['createdAt'] as String?,
      elapsedTime: ElapsedTimeModel.fromJsonOrNull(json['elapsedTime']),
    );
  }
}
