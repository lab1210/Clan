import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/exceptions/message_exception.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_request.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_response.dart';
import 'package:my_clan/presentation/features/auth/data/repository/login_repository.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/utils/enums.dart';

import '../../../../../config/base_state.dart';

class LoginNotifier extends AutoDisposeNotifier<BaseState<LoginResponse>> {
  LoginNotifier();

  late LoginRepository _repository;
  final SecureStorageService _secureStorageService = SecureStorageService();

  @override
  BaseState<LoginResponse> build() {
    _repository = ref.read(loginRepositoryProvider);
    return BaseState.initial();
  }

  Future<void> login({
    required LoginRequest data,
    required void Function(String error) onError,
    required void Function(String message) onSuccess,
  }) async {
    state = state.copyWith(state: LoadState.loading);

    try {
      // Get the RegisterResponse directly from the repository
      final registerResponse = await _repository.login(data);

      // Check if access token exists
      final token = registerResponse.accessToken;
      final userId = registerResponse.userId;
      if (token == null || token.isEmpty) {
        throw MessageException(message: 'Access token is missing or empty');
      }

      // Save the token
      await _secureStorageService.writeAccessToken(token: token);
      await _secureStorageService.writeUserId(userId: userId);

      // Update state with success
      state = state.copyWith(state: LoadState.success, data: registerResponse);
      await _secureStorageService.storeProfile(registerResponse);
      onSuccess('Login successful');
    } catch (e) {
      log('Login error: ${e.toString()}');
      state = state.copyWith(state: LoadState.error);

      if (e is MessageException) {
        onError(e.message);
      } else {
        onError('Login failed: ${e.toString()}');
      }
    }
  }
}

final loginNotifier =
    NotifierProvider.autoDispose<LoginNotifier, BaseState<LoginResponse>>(
  LoginNotifier.new,
);
