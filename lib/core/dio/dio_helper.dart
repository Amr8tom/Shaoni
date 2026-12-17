import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shaoni/core/local_storage/local_storage.dart';
import 'package:shaoni/core/local_storage/storage_keys.dart';
import '../error/failure.dart';
import '../../generated/l10n.dart';

import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  final LocalStorage _storage;
  final Dio dio;

  DioHelper(this._storage) : dio = Dio() {
    /// Adding Pretty Dio Logger for debugging
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
      ),
    );
  }

  String get _token => _storage.getString(key: StorageKeys.token.name) ?? '';

  String get _language =>
      _storage.getString(key: StorageKeys.lang.name) ?? _storage.cachedLanguage;

  Map<String, dynamic> get _headers => {
        "Authorization": "Bearer $_token",
        "App-Language": _language,
      };

  bool _isSuccess(int? code) => code != null && code >= 200 && code < 300;

  /// Reads a readable message from an error response body
  ServerFailure _failureFromResponse(Response? response) {
    final data = response?.data;
    String? message;
    if (data is Map) {
      final errors = data['errors'];
      message = data['message']?.toString() ??
          data['title']?.toString() ??
          (errors is List && errors.isNotEmpty
              ? errors.first.toString()
              : null);
    } else if (data is String && data.trim().isNotEmpty && data.length < 300) {
      message = data;
    }
    return ServerFailure(
      message: (message == null || message.trim().isEmpty)
          ? S.current.error
          : message,
    );
  }

  /// Turns a Dio error (no internet, timeout, bad status) into a ServerFailure
  /// so every repository's `on ServerFailure` catch receives it.
  ServerFailure _failureFromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ServerFailure(message: S.current.noInternetConnection);
      case DioExceptionType.badResponse:
        return _failureFromResponse(e.response);
      default:
        return ServerFailure(message: S.current.error);
    }
  }

  Future getData({
    required String url,
    bool isHeader = true,
    Map<String, dynamic>? data,
  }) async {
    try {
      Response response = await dio.get(
        url,
        options: isHeader
            ? Options(
                headers: _headers,
              )
            : null,
        data: data,
      );
      if (response.statusCode == 200) {
        return response.data;
      }
    } on DioException catch (e) {
      throw _failureFromDio(e);
    }
  }

  Future<Map<String, dynamic>?> postData({
    required String url,
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      Response response = await dio.post(
        url,
        data: body,
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: _headers,
        ),
      );
      if (_isSuccess(response.statusCode)) {
        return response.data is Map<String, dynamic> ? response.data : null;
      }
      throw _failureFromResponse(response);
    } on DioException catch (e) {
      throw _failureFromDio(e);
    }
  }

  Future<dynamic> postDataWithStringBody({
    required String url,
    String? body,
    String? token,
  }) async {
    try {
      Response response = await dio.post(
        url,
        data: body,
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: _headers,
        ),
      );
      if (response.statusCode == 204 ||
          response.statusCode == 200 ||

          ///401 unauthorized
          response.statusCode == 401 ||
          response.statusCode == 400 ||
          response.statusCode == 201) {
        return response.data;
      } else if (response.statusCode == 403) {
        throw ServerFailure(
          message: '================== server failure =============',
        );
      }
    } on DioException {
      rethrow;
    }
    return null;
  }

  Future<Map<String, dynamic>?> postFormData({
    bool handleError = true,
    required String url,
    FormData? formData,
    String? token,
  }) async {
    try {
      Response response = await dio.post(
        url,
        data: formData,
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            // 'Content-Type': 'application/json',
            'Content-Type': 'multipart/form-data',
            ..._headers,
          },
        ),
      );
      if (!_isSuccess(response.statusCode)) {
        throw _failureFromResponse(response);
      }
      return response.data is Map<String, dynamic> ? response.data : null;
    } on DioException catch (e) {
      throw _failureFromDio(e);
    }
  }

  Future<Response> postDataWithoutAuth({
    bool handleError = true,
    required String url,
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      Response response = await dio.post(
        url,
        data: body,
        options: Options(
          /// validate status option to prevent dio from throwing error automatically and let me handle it
          followRedirects: false,
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 204 ||
          response.statusCode == 200 ||
          response.statusCode == 201) {
      } else if (response.statusCode == 403) {
        throw ServerFailure.fromString(response.data);
      } else if (response.statusCode == 401) {
        throw ServerFailure(message: " unauthorized");
      } else if (response.statusCode == 400) {
        throw ValidationFailure.fromMap(response.data);
      }
      return response;
    } on DioException {
      rethrow;
    }
  }

  Future<Response> putData({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    try {
      return await dio.put(
        url,
        data: body,
        options: Options(
          headers: _headers,
        ),
      );
    } on DioException catch (e) {
      throw _failureFromDio(e);
    }
  }

  Future<Response> patchData({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    return await dio.patch(
      url,
      data: body,
      options: Options(
        headers: _headers,
      ),
    );
  }

  Future<Response> deleteFromCart({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    return await dio.put(
      url,
      data: body,
      options: Options(
        headers: _headers,
      ),
    );
  }

  Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    return await dio.delete(
      url,
      data: body,
      options: Options(
        headers: _headers,
      ),
    );
  }
}
