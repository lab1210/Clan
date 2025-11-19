import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/exceptions/message_exception.dart';
import 'package:my_clan/presentation/features/auth/data/model/registration_request.dart';
import 'package:my_clan/presentation/features/auth/data/model/registration_response.dart';
import 'package:my_clan/presentation/features/auth/data/repository/registration_repository.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/utils/enums.dart';

import '../../../../../config/base_state.dart';

class RegisterNotifier
    extends AutoDisposeNotifier<BaseState<RegisterResponse>> {
  RegisterNotifier();

  late RegistrationRepository _repository;
  final SecureStorageService _secureStorageService = SecureStorageService();

  @override
  BaseState<RegisterResponse> build() {
    _repository = ref.read(registerRepositoryProvider);
    return BaseState.initial();
  }

  Future<void> register({
    required RegisterRequest data,
    required void Function(String error) onError,
    required void Function(String message) onSuccess,
  }) async {
    state = state.copyWith(state: LoadState.loading);

    try {
      // Get the RegisterResponse directly from the repository
      final registerResponse = await _repository.register(data);

      if (registerResponse.status == 'error') {}

      final token = registerResponse.accessToken;
      if (token == null || token.isEmpty) {
        log('Access token is missing. Response: ${registerResponse.toJson()}');
        throw MessageException(
            message: 'Access token is missing from server response.');
      }

      // Save the token
      await _secureStorageService.writeAccessToken(token: token);

      // Update state with success
      state = state.copyWith(state: LoadState.success, data: registerResponse);

      onSuccess('Registration successful');
    } catch (e) {
      log('Registration error: ${e.toString()}');
      state = state.copyWith(state: LoadState.error);

      if (e is MessageException) {
        onError(e.message);
      } else {
        onError('Registration failed: ${e.toString()}');
      }
    }
  }
}

final registerNotifier =
    NotifierProvider.autoDispose<RegisterNotifier, BaseState<RegisterResponse>>(
  RegisterNotifier.new,
);
