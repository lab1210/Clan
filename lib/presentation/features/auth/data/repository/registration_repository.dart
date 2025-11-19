import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/config/app_constants.dart';
import 'package:my_clan/presentation/features/auth/data/model/registration_request.dart';
import 'package:my_clan/presentation/features/auth/data/model/registration_response.dart';
import 'package:my_clan/services/api_service.dart';

class RegistrationRepository {
  final ApiService _apiService;

  RegistrationRepository(this._apiService);

  Future<RegisterResponse> register(RegisterRequest request) async {
    try {
      final response = await _apiService.postRequest(
        endpoint: AppContants.register,
        requestBody: request.toJson(),
      );

      final statusCode = response.statusCode;
      final responseData = response.data;

      if (statusCode == 200 && responseData is Map<String, dynamic>) {
        try {
          final registerResponse = RegisterResponse.fromJson(responseData);

          return registerResponse;
        } catch (parseError) {
          log('Error parsing RegisterResponse: $parseError');

          try {
            // Try to extract the necessary parts
            final userData = responseData['details'] as Map<String, dynamic>?;
            // final accessToken = responseData['accessToken'] as String?;
            final accessToken =
                responseData['access_token'] ?? responseData['accessToken'];

            final tokenType = responseData['tokenType'] as String?;

            if (userData != null && accessToken != null) {
              final data = RegistrationData.fromJson(userData);
              return RegisterResponse(
                details: data,
                accessToken: accessToken,
                tokenType: tokenType,
              );
            }
          } catch (e) {
            log('Failed to manually construct RegisterResponse: $e');
          }

          throw Exception('Failed to parse registration response: $parseError');
        }
      }

      // Handle error responses
      final message = responseData is Map<String, dynamic>
          ? responseData['message'] ?? 'Unexpected server response'
          : 'Unexpected server response';

      throw Exception(message);
    } on DioException catch (e) {
      final errorData = e.response?.data;
      final message = errorData is Map<String, dynamic>
          ? errorData['message'] ?? 'An unknown error occurred'
          : 'An unknown error occurred';

      throw Exception(message);
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }
}

final registerRepositoryProvider = Provider<RegistrationRepository>(
  (ref) => RegistrationRepository(ref.read(networkServiceProvier)),
);
