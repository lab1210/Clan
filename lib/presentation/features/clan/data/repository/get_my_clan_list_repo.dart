import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/config/app_constants.dart';
import 'package:my_clan/exceptions/app_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_response.dart';
import 'package:my_clan/services/api_service.dart';

class GetMyClanListRepository {
  final ApiService _apiService;

  GetMyClanListRepository(this._apiService);

  Future<List<MyClanListData>> getMyClanList(
      GetMyClanListRequest request) async {
    try {
      final response = await _apiService.postRequest(
        endpoint: AppContants.getMyClanList,
        requestBody: request.toJson(),
      );

      final statusCode = response.statusCode;
      final responseData = response.data;

      if ((statusCode == 200 || statusCode == 201) &&
          responseData is Map<String, dynamic>) {
        try {
          final plansResponse = GetMyClanListResponse.fromJson(responseData);

          return plansResponse.data ?? [];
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

final getMyClanListRepositoryProvider = Provider<GetMyClanListRepository>(
  (ref) => GetMyClanListRepository(ref.read(networkServiceProvier)),
);
