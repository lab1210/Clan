import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/exceptions/message_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/start_clan_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/start_clan_response.dart';
import 'package:my_clan/presentation/features/clan/data/repository/start_clan_repo.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/utils/enums.dart';

import '../../../../../config/base_state.dart';

class StartClanNotifier
    extends AutoDisposeNotifier<BaseState<StartClanResponse>> {
  StartClanNotifier();

  late StartClanRepository _repository;
  final SecureStorageService _secureStorageService = SecureStorageService();

  @override
  BaseState<StartClanResponse> build() {
    _repository = ref.read(startClanRepositoryProvider);
    return BaseState.initial();
  }

  Future<void> startClan({
    required String clanId,
    required void Function(String error) onError,
    required void Function(String message) onSuccess,
  }) async {
    state = state.copyWith(state: LoadState.loading);

    final userId = await _secureStorageService.readUserId();
    final data = StartClanRequest(userId: userId.toString(), clanId: clanId);
    try {
      final response = await _repository.startClan(data);

      state = state.copyWith(state: LoadState.success, data: response);
      onSuccess(response.message ?? '');
    } catch (e) {
      state =
          state.copyWith(state: LoadState.error, errorMessage: e.toString());

      if (e is MessageException) {
        onError(e.toString());
      } else {
        onError(e.toString());
      }
    }
  }
}

final startClanNotifier = NotifierProvider.autoDispose<StartClanNotifier,
    BaseState<StartClanResponse>>(
  StartClanNotifier.new,
);
