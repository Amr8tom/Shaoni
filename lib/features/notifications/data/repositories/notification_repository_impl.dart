import 'package:dartz/dartz.dart';
import 'package:shaoni/core/connection/check_network.dart';
import 'package:shaoni/core/error/failure.dart';

import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../domain/use_cases/get_notifications_use_case.dart';
import '../data_sources/notification_local_data_source.dart';
import '../data_sources/notification_remote_data_source.dart';

class NotificationRepositoryImp implements NotificationRepository {
  final NotificationRemoteDataSource _remote;
  final NotificationLocalDataSource _local;
  final NetworkInfo _networkInfo;

  NotificationRepositoryImp(this._remote, this._local, this._networkInfo);

  @override
  Future<Either<Failure, NotificationsPage>> getNotifications({
    required GetNotificationsParams params,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remote.getNotifications(params: params);
        // Cache only the first page so the list can render offline.
        if (params.page == 1) {
          await _local.cacheNotifications(page: response);
        }
        return Right(response);
      } on ServerFailure catch (e) {
        return _cached(
            fallback: ServerFailure(message: e.message), params: params);
      }
    }
    return _cached(fallback: CacheFailure(), params: params);
  }

  /// Returns the cached first page; later pages have no cache, so they surface
  /// the original failure instead.
  Future<Either<Failure, NotificationsPage>> _cached({
    required Failure fallback,
    required GetNotificationsParams params,
  }) async {
    if (params.page != 1) return Left(fallback);
    try {
      final cached = await _local.getNotifications();
      return Right(cached);
    } on CacheFailure {
      return Left(fallback);
    }
  }
}
