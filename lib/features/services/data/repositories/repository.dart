import 'package:dartz/dartz.dart';

import '../../../../core/connection/check_network.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/usecases/base_usecase.dart';
import '../../domain/entity/all_services.dart';
import '../../domain/repository/repository.dart';
import '../data_sources/local_data_sources.dart';
import '../data_sources/remote_data_sources.dart';

class ServicesRepositoryImp extends ServicesRepository {
  final ServicesLocalDataSources _local;
  final ServicesRemoteDataSources _remote;
  final NetworkInfo _networkInfo;

  ServicesRepositoryImp(this._local, this._remote, this._networkInfo);

  @override
  Future<Either<Failure, AllServices>> getAllPermissionServices({
    required NoParams params,
  }) async {
    // The connectivity check can report a live interface while the internet is
    // actually unreachable (captive wifi, dead hotspot, expired data). Guard it
    // and treat any failure as "offline" so we fall through to the cache.
    bool connected = false;
    try {
      connected = await _networkInfo.isConnected;
    } catch (_) {
      connected = false;
    }

    if (connected) {
      try {
        final response = await _remote.getAllServices();
        await _local.cacheAllServices(response);
        return Right(response);
      } on ServerFailure catch (e) {
        // Connected but the request failed — serve the last cached services so
        // the categories/sub-categories still render.
        return _cachedServices(fallback: ServerFailure(message: e.message));
      }
    }

    // Offline — serve the cache.
    return _cachedServices(fallback: CacheFailure());
  }

  /// Returns the cached services, or [fallback] when nothing is cached yet.
  Future<Either<Failure, AllServices>> _cachedServices({
    required Failure fallback,
  }) async {
    try {
      final cached = await _local.getAllServices();
      if (cached.services.isNotEmpty) return Right(cached);
      return Left(fallback);
    } catch (_) {
      return Left(fallback);
    }
  }
}
