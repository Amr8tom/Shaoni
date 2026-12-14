import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:shaoni/core/error/failure.dart';
import 'package:shaoni/core/utils/usecases/base_usecase.dart';

import '../entities/status.dart';
import '../repositories/repository.dart';

/// Fetches the ordered workflow statuses (with localized names) for a service,
/// used to show the real stage names in the request stage stepper.
class GetStatusByServiceIdUseCase
    extends UseCase<List<Status>, GetStatusByServiceIdParams> {
  final MyRequestsRepository repository;

  GetStatusByServiceIdUseCase(this.repository);

  @override
  Future<Either<Failure, List<Status>>> call(
      {required GetStatusByServiceIdParams params}) async {
    return await repository.getStatusByServiceId(serviceId: params.serviceId);
  }
}

class GetStatusByServiceIdParams extends Equatable {
  final int serviceId;

  const GetStatusByServiceIdParams({required this.serviceId});

  @override
  List<Object?> get props => [serviceId];
}
