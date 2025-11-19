import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/config/app_constants.dart';
import 'package:my_clan/exceptions/app_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/create_clan_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/create_clan_response.dart';
import 'package:my_clan/services/api_service.dart';

class CreateClanRepository {
  final ApiService _apiService;

  CreateClanRepository(this._apiService);

  Future<CreateClanResponse> createClan(CreateClanRequest request) async {
    try {
      final response = await _apiService.postRequest(
        endpoint: AppContants.createClan,
        requestBody: request.toJson(),
      );

      final statusCode = response.statusCode;
      final responseData = response.data;

      if ((statusCode == 200 || statusCode == 201) &&
          responseData is Map<String, dynamic>) {
        try {
          final plansResponse = CreateClanResponse.fromJson(responseData);

          return plansResponse;
        } catch (parseError) {
          log('Error parsing RegisterResponse: $parseError');

          throw ApiException(
              'Failed to parse registration response: $parseError');
        }
      }

      // Handle error responses
      final message = responseData is Map<String, dynamic>
          ? responseData['data']['message'] ?? 'Unexpected server response'
          : 'Unexpected server response';

      throw ApiException(message, statusCode);
    } on DioException catch (e) {
      throw AppExceptions.handleError(e, messageData: 'Request failed');
    } catch (e) {
      final error = e.toString().replaceAll('Exception', '');
      throw ApiException(error);
    }
  }
}

final createClanRepositoryProvider = Provider<CreateClanRepository>(
  (ref) => CreateClanRepository(ref.read(networkServiceProvier)),
);
