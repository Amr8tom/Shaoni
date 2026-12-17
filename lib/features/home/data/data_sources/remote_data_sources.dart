import 'dart:convert';

import 'package:shaoni/core/constants/api_constants.dart';
import 'package:shaoni/core/error/failure.dart';
import 'package:shaoni/features/home/data/model/all_status_count_model.dart';
import 'package:shaoni/features/home/data/model/annual_leave_balance_model.dart';
import 'package:shaoni/features/home/data/model/needs_attention_model.dart';
import 'package:shaoni/features/home/data/model/request_chart_data_model.dart';

import '../../../../core/dio/dio_helper.dart';

abstract class HomeRemoteDataSources {
  Future<List<AllStatusCountModel>> getAllStatusCountForAllServices();
  Future<AnnualLeaveBalanceModel> getAnnualLeaveBalance();
  Future<RequestChartDataModel> getRequestChartData({required int userId});
  Future<NeedsAttentionModel> getNeedsAttention();
}

class HomeRemoteDataSourcesImp implements HomeRemoteDataSources {
  final DioHelper _dio;

  HomeRemoteDataSourcesImp(this._dio);

  @override
  Future<List<AllStatusCountModel>> getAllStatusCountForAllServices() async {
    try {
      final response = await _dio.getData(url: URL.getAllRequestsStatusCount);
      if (response == null) {
        throw ServerFailure(message: 'No Data');
      }
      return (response as List)
          .map((e) => AllStatusCountModel.fromJson(e))
          .toList();
    } on ServerFailure catch (e) {
      throw ServerFailure(message: e.message);
    }
  }

  @override
  Future<AnnualLeaveBalanceModel> getAnnualLeaveBalance() async {
    try {
      final response = await _dio.getData(url: URL.annualLeaveDetails);
      if (response == null) {
        throw ServerFailure(message: 'No Data');
      }
      return AnnualLeaveBalanceModel.fromJson(response as Map<String, dynamic>);
    } on ServerFailure catch (e) {
      throw ServerFailure(message: e.message);
    }
  }

  @override
  Future<RequestChartDataModel> getRequestChartData({
    required int userId,
  }) async {
    try {
      final response = await _dio.getData(
        url: '${URL.getRequestChartData}?userId=$userId',
      );
      if (response == null) {
        throw ServerFailure(message: 'No Data');
      }
      final decoded = response is String ? jsonDecode(response) : response;
      return RequestChartDataModel.fromJson(decoded as Map<String, dynamic>);
    } on ServerFailure catch (e) {
      throw ServerFailure(message: e.message);
    }
  }

  @override
  Future<NeedsAttentionModel> getNeedsAttention() async {
    try {
      // The home section only needs the action items, not the notifications
      final response = await _dio.getData(
        url: '${URL.needsAttention}?includeUpdates=false',
      );
      if (response == null) {
        throw ServerFailure(message: 'No Data');
      }
      final decoded = response is String ? jsonDecode(response) : response;
      if (decoded is! Map<String, dynamic>) {
        throw ServerFailure(message: 'No Data');
      }
      // Accept both the plain object and a `{ "data": { ... } }` wrapper
      final body = decoded['data'] is Map<String, dynamic>
          ? decoded['data'] as Map<String, dynamic>
          : decoded;
      return NeedsAttentionModel.fromJson(body);
    } on ServerFailure catch (e) {
      throw ServerFailure(message: e.message);
    }
  }
}
