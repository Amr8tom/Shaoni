import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:shaoni/core/error/failure.dart';
import 'package:shaoni/core/utils/usecases/base_usecase.dart';

import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class GetNotificationsUseCase
    extends UseCase<NotificationsPage, GetNotificationsParams> {
  final NotificationRepository _repository;

  GetNotificationsUseCase(this._repository);

  @override
  Future<Either<Failure, NotificationsPage>> call({
    required GetNotificationsParams params,
  }) async {
    return await _repository.getNotifications(params: params);
  }
}

class GetNotificationsParams extends Equatable {
  final int page;
  final int pageSize;

  const GetNotificationsParams({required this.page, this.pageSize = 20});

  @override
  List<Object?> get props => [page, pageSize];
}
