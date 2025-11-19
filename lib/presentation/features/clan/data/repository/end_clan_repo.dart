import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/config/app_constants.dart';
import 'package:my_clan/exceptions/app_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/end_clan_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/end_clan_response.dart';
import 'package:my_clan/services/api_service.dart';

class EndClanRepository {
  final ApiService _apiService;

  EndClanRepository(this._apiService);

  Future<EndClanResponse> endClan(EndClanRequest request) async {
    try {
      final response = await _apiService.postRequest(
        endpoint: AppContants.endClan,
        requestBody: request.toJson(),
      );

      final statusCode = response.statusCode;
      final responseData = response.data;

      if ((statusCode == 200 || statusCode == 201) &&
          responseData is Map<String, dynamic>) {
        try {
          final plansResponse = EndClanResponse.fromJson(responseData);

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

final endClanRepositoryProvider = Provider<EndClanRepository>(
  (ref) => EndClanRepository(ref.read(networkServiceProvier)),
);
