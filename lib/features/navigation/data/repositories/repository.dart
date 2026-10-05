import 'package:dartz/dartz.dart';
import 'package:shaoni/features/navigation/data/data_sources/local_data_sources.dart';
import 'package:shaoni/features/navigation/data/data_sources/remote_data_sources.dart';

import '../../../../core/connection/check_network.dart';
import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../domain/repositories/repositories.dart';
import '../../domain/use_cases/get_user_data_use_case.dart';

class NavigationRepositoryImp implements NavigationRepository {
  final NavigationRemoteDataSources _remote;
  final NavigationLocalDataSources _local;
  final NetworkInfo _networkInfo;

  const NavigationRepositoryImp(this._remote, this._local, this._networkInfo);

  @override
  Future<Either<Failure, int>> getCountUnreadedNotification() async {
    if (await _networkInfo.isConnected) {
      try {
        return right(await _remote.getUnreadedNotifications());
      } on ServerFailure {
        return left(ServerFailure(message: "server failure "));
      }
    } else {
      return left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUserData({
    required GetUserDataParams params,
  }) async {
    // Guard the connectivity check: a live interface may still have no usable
    // internet, so treat any check failure as offline and fall back to cache.
    bool connected = false;
    try {
      connected = await _networkInfo.isConnected;
    } catch (_) {
      connected = false;
    }

    if (connected) {
      try {
        final result = await _remote.getUserData(params: params);
        await _local.cacheUserData(user: result);
        return right(result);
      } on ServerFailure {
        // Request failed — serve the last cached user instead of signing out.
        return _cachedUser(fallback: ServerFailure(message: "Server Failure"));
      }
    }

    return _cachedUser(fallback: CacheFailure());
  }

  /// Returns the cached user, or [fallback] when nothing is cached yet.
  Future<Either<Failure, UserEntity>> _cachedUser({
    required Failure fallback,
  }) async {
    try {
      return right(await _local.getUserData());
    } catch (_) {
      return left(fallback);
    }
  }
}
