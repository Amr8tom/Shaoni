import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final int id;
  final String type;
  final String titleAr;
  final String titleEn;
  final String messageAr;
  final String messageEn;
  final int? relatedRequestId;
  final String serviceCode;
  final String statusTechName;
  final bool isRead;
  final String createdAt;
  final String? readAt;

  const NotificationEntity({
    required this.id,
    this.type = '',
    this.titleAr = '',
    this.titleEn = '',
    this.messageAr = '',
    this.messageEn = '',
    this.relatedRequestId,
    this.serviceCode = '',
    this.statusTechName = '',
    this.isRead = false,
    this.createdAt = '',
    this.readAt,
  });

  @override
  List<Object?> get props => [
        id,
        type,
        titleAr,
        titleEn,
        messageAr,
        messageEn,
        relatedRequestId,
        serviceCode,
        statusTechName,
        isRead,
        createdAt,
        readAt,
      ];
}

/// A single page of notifications plus the server-side counters.
class NotificationsPage extends Equatable {
  final List<NotificationEntity> items;
  final int totalCount;
  final int unreadCount;

  const NotificationsPage({
    this.items = const [],
    this.totalCount = 0,
    this.unreadCount = 0,
  });

  @override
  List<Object?> get props => [items, totalCount, unreadCount];
}
