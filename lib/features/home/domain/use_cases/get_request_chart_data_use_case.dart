import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:shaoni/core/error/failure.dart';
import 'package:shaoni/core/utils/usecases/base_usecase.dart';

import '../entities/request_chart_data.dart';
import '../repositories/home_repositories.dart';

class GetRequestChartDataUseCase
    extends UseCase<RequestChartData, GetRequestChartDataParams> {
  final HomeRepositories _repository;

  GetRequestChartDataUseCase(this._repository);

  @override
  Future<Either<Failure, RequestChartData>> call({
    required GetRequestChartDataParams params,
  }) async {
    return await _repository.getRequestChartData(params: params);
  }
}

class GetRequestChartDataParams extends Equatable {
  final int userId;

  const GetRequestChartDataParams({required this.userId});

  @override
  List<Object?> get props => [userId];
}
