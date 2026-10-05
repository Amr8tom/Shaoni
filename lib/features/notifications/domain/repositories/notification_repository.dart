import 'package:dartz/dartz.dart';
import 'package:shaoni/core/error/failure.dart';

import '../entities/notification_entity.dart';
import '../use_cases/get_notifications_use_case.dart';

abstract class NotificationRepository {
  Future<Either<Failure, NotificationsPage>> getNotifications({
    required GetNotificationsParams params,
  });
}
