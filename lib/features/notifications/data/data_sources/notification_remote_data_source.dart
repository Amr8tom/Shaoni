import 'dart:convert';

import 'package:shaoni/core/constants/api_constants.dart';
import 'package:shaoni/core/dio/dio_helper.dart';
import 'package:shaoni/core/error/failure.dart';

import '../../domain/use_cases/get_notifications_use_case.dart';
import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<NotificationsPageModel> getNotifications({
    required GetNotificationsParams params,
  });
}

class NotificationRemoteDataSourceImp implements NotificationRemoteDataSource {
  final DioHelper _dio;

  const NotificationRemoteDataSourceImp(this._dio);

  @override
  Future<NotificationsPageModel> getNotifications({
    required GetNotificationsParams params,
  }) async {
    try {
      final response = await _dio.getData(
        url: '${URL.getNotifications}'
            '?page=${params.page}&pageSize=${params.pageSize}',
      );
      if (response == null) throw ServerFailure(message: 'server failure');
      final decoded = response is String ? jsonDecode(response) : response;
      return NotificationsPageModel.fromJson(decoded as Map<String, dynamic>);
    } on ServerFailure catch (e) {
      throw ServerFailure(message: e.message);
    }
  }
}
