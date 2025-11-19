// app_exception.dart
import 'package:dio/dio.dart';
import 'package:my_clan/exceptions/logger.dart';

// Custom exception class that only contains the message
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class AppExceptions {
  // Method to handle DioException and throw ApiException
  static Never handleError(DioException e, {String? messageData}) {
    debugLog(e);

    final statusCode = e.response?.statusCode ?? 500;

    if (e.response != null && DioExceptionType.badResponse == e.type) {
      final responseData = e.response?.data;

      // Server-side error
      if (statusCode >= 500) {
        throw ApiException('A server error occurred', statusCode);
      }

      // Payload too large
      if (statusCode == 413) {
        throw ApiException('File size too large', statusCode);
      }

      // If data is a Map
      if (responseData is Map) {
        debugLog(responseData);

        // Extract message from response - this should now work correctly
        final message =
            responseData['message'] ?? messageData ?? 'An error occurred';
        throw ApiException(message, statusCode);
      }

      // If error is a plain string
      if (responseData is String) {
        debugLog(responseData);
        throw ApiException(responseData, statusCode);
      }
    }

    // Fallback for all other cases (connection issues, etc.)
    final message = messageData ?? _mapException(e.type);
    throw ApiException(message, statusCode);
  }

  // Helper method to handle general exceptions
  static Never handleGeneralError(dynamic error, {String? fallbackMessage}) {
    if (error is DioException) {
      handleError(error, messageData: fallbackMessage);
    }

    final message = fallbackMessage ?? 'An unexpected error occurred';
    throw ApiException(message);
  }

  static String _mapException(DioExceptionType? error) {
    switch (error) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return 'Your connection timed out';
      case DioExceptionType.connectionError:
        return 'Please check your internet connection';
      default:
        return 'An error occurred';
    }
  }
}
