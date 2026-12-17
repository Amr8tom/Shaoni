import 'package:dartz/dartz.dart';
import 'package:shaoni/core/error/failure.dart';
import 'package:shaoni/core/utils/usecases/base_usecase.dart';

import '../entities/all_status_count.dart';
import '../entities/annual_leave_balance.dart';
import '../entities/needs_attention.dart';
import '../entities/request_chart_data.dart';
import '../use_cases/get_request_chart_data_use_case.dart';

abstract class HomeRepositories {
  Future<Either<Failure, List<AllStatusCount>>> getAllStatusCountForAllServices(
      {required NoParams params});

  Future<Either<Failure, AnnualLeaveBalance>> getAnnualLeaveBalance();

  Future<Either<Failure, RequestChartData>> getRequestChartData({
    required GetRequestChartDataParams params,
  });

  Future<Either<Failure, NeedsAttention>> getNeedsAttention();
}
