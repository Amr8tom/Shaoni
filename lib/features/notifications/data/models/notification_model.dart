import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    super.type,
    super.titleAr,
    super.titleEn,
    super.messageAr,
    super.messageEn,
    super.relatedRequestId,
    super.serviceCode,
    super.statusTechName,
    super.isRead,
    super.createdAt,
    super.readAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as int? ?? 0,
      type: (json['type'] ?? '').toString(),
      titleAr: (json['titleAr'] ?? '').toString(),
      titleEn: (json['titleEn'] ?? '').toString(),
      messageAr: (json['messageAr'] ?? '').toString(),
      messageEn: (json['messageEn'] ?? '').toString(),
      relatedRequestId: json['relatedRequestId'] as int?,
      serviceCode: (json['serviceCode'] ?? '').toString(),
      statusTechName: (json['statusTechName'] ?? '').toString(),
      isRead: json['isRead'] as bool? ?? false,
      createdAt: (json['createdAt'] ?? '').toString(),
      readAt: json['readAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'titleAr': titleAr,
        'titleEn': titleEn,
        'messageAr': messageAr,
        'messageEn': messageEn,
        'relatedRequestId': relatedRequestId,
        'serviceCode': serviceCode,
        'statusTechName': statusTechName,
        'isRead': isRead,
        'createdAt': createdAt,
        'readAt': readAt,
      };
}

class NotificationsPageModel extends NotificationsPage {
  const NotificationsPageModel({
    super.items,
    super.totalCount,
    super.unreadCount,
  });

  factory NotificationsPageModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    return NotificationsPageModel(
      items: rawItems is List
          ? rawItems
              .whereType<Map<String, dynamic>>()
              .map(NotificationModel.fromJson)
              .toList()
          : const [],
      totalCount: json['totalCount'] as int? ?? 0,
      unreadCount: json['unreadCount'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'items': items
            .map((e) => NotificationModel(
                  id: e.id,
                  type: e.type,
                  titleAr: e.titleAr,
                  titleEn: e.titleEn,
                  messageAr: e.messageAr,
                  messageEn: e.messageEn,
                  relatedRequestId: e.relatedRequestId,
                  serviceCode: e.serviceCode,
                  statusTechName: e.statusTechName,
                  isRead: e.isRead,
                  createdAt: e.createdAt,
                  readAt: e.readAt,
                ).toJson())
            .toList(),
        'totalCount': totalCount,
        'unreadCount': unreadCount,
      };
}
