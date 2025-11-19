import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/config/app_constants.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_request.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_response.dart';
import 'package:my_clan/services/api_service.dart';

class LoginRepository {
  final ApiService _apiService;

  LoginRepository(this._apiService);

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _apiService.postRequest(
        endpoint: AppContants.login,
        requestBody: request.toJson(),
      );

      final statusCode = response.statusCode;
      final responseData = response.data;

      if (statusCode == 200 && responseData is Map<String, dynamic>) {
        try {
          final loginResponse = LoginResponse.fromJson(responseData);

          return loginResponse;
        } catch (parseError) {
          throw Exception('Failed to parse Login response: $parseError');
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
      throw Exception('Login failed: ${e.toString()}');
    }
  }
}

final loginRepositoryProvider = Provider<LoginRepository>(
  (ref) => LoginRepository(ref.read(networkServiceProvier)),
);
