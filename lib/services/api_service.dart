import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/services/data_storage.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: "https://myclan.group/app",
        connectTimeout: const Duration(minutes: 2),
        receiveTimeout: const Duration(minutes: 2),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      if (kDebugMode)
        LogInterceptor(
          responseBody: true,
          error: true,
          requestHeader: true,
          responseHeader: true,
          request: true,
          requestBody: true,
        ),
      // Remove the InterceptorsWrapper that's causing the issue
    ]);
  }

  Future<Response> getRequest({
    required String endpoint,
    Map<String, dynamic>? query,
    bool isProtected = true,
  }) async {
    try {
      final headers = isProtected ? await _fetchHeaders() : null;
      return await _dio.get(
        endpoint,
        queryParameters: query,
        options: Options(headers: headers),
      );
    } catch (e) {
      _handleException(e);
      rethrow;
    }
  }

  Future<Response> postRequest({
    required String endpoint,
    Map<String, dynamic>? query,
    Object? requestBody,
    bool isProtected = true,
  }) async {
    try {
      final headers = isProtected ? await _fetchHeaders() : null;
      return await _dio.post(
        endpoint,
        data: requestBody,
        queryParameters: query,
        options: Options(headers: headers),
      );
    } catch (e) {
      _handleException(e);
      rethrow;
    }
  }

  Future<Response> putRequest({
    required String endpoint,
    Map<String, dynamic>? query,
    Object? requestBody,
    bool isProtected = true,
  }) async {
    try {
      final headers = isProtected ? await _fetchHeaders() : null;
      return await _dio.put(
        endpoint,
        data: requestBody,
        queryParameters: query,
        options: Options(headers: headers),
      );
    } catch (e) {
      _handleException(e);
      rethrow;
    }
  }

  Future<Response> deleteRequest({
    required String endpoint,
    Map<String, dynamic>? query,
    Object? requestBody,
    bool isProtected = true,
  }) async {
    try {
      final headers = isProtected ? await _fetchHeaders() : null;
      return await _dio.delete(
        endpoint,
        data: requestBody,
        queryParameters: query,
        options: Options(headers: headers),
      );
    } catch (e) {
      _handleException(e);
      rethrow;
    }
  }

  Future<Response> requestWithFile({
    required String endpoint,
    required String fileName,
    required List<int> fileBytes,
    Map<String, dynamic>? query,
    bool isProtected = true,
    Map<String, dynamic>? otherFieldsInRequest,
  }) async {
    try {
      final formData = FormData.fromMap({
        ...?otherFieldsInRequest,
        fileName: MultipartFile.fromBytes(fileBytes),
      });

      final headers = isProtected ? await _fetchHeaders() : null;

      return await _dio.post(
        endpoint,
        data: formData,
        queryParameters: query,
        options: Options(headers: headers),
      );
    } catch (e) {
      _handleException(e);
      rethrow;
    }
  }

  Future<Map<String, String>> _fetchHeaders() async {
    final token = await SecureStorageService().readAccessToken() ?? '';
    log('This is user token $token');
    return {'Authorization': 'Bearer $token'};
  }

  void _handleException(Object error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timed out.');
      }

      final statusCode = error.response?.statusCode;

      final responseData = error.response?.data;
      final message = responseData?['message'] ??
          responseData?['error'] ??
          responseData?['data']?['message'] ??
          responseData?['data']?['error'];

      log('This is message $message');
      log('This is error message ${error.response?.data?['error']}');
      log('This is status code $statusCode');

      switch (statusCode) {
        case 401:
          throw Exception('Unauthorized: $message');
        case 403:
          throw Exception('Forbidden: $message');
        case 404:
          throw Exception('Not found: $message');
        case 500:
          throw Exception('Server error: $message');
        default:
          throw Exception(message ?? 'An unknown error occurred');
      }
    } else if (error is SocketException) {
      throw Exception('No Internet connection.');
    } else {
      throw Exception('Unexpected error: ${error.toString()}');
    }
  }
}

// Fix the duplicate provider (you had two slightly different names)
final networkServiceProvier = Provider((ref) => ApiService());
