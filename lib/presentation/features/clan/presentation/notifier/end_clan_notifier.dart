import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/exceptions/message_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/end_clan_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/end_clan_response.dart';
import 'package:my_clan/presentation/features/clan/data/repository/end_clan_repo.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/utils/enums.dart';

import '../../../../../config/base_state.dart';

class EndClanNotifier extends AutoDisposeNotifier<BaseState<EndClanResponse>> {
  EndClanNotifier();

  late EndClanRepository _repository;
  final SecureStorageService _secureStorageService = SecureStorageService();

  @override
  BaseState<EndClanResponse> build() {
    _repository = ref.read(endClanRepositoryProvider);
    return BaseState.initial();
  }

  Future<void> endClan({
    required String clanId,
    required void Function(String error) onError,
    required void Function(String message) onSuccess,
  }) async {
    state = state.copyWith(state: LoadState.loading);

    final userId = await _secureStorageService.readUserId();
    final data = EndClanRequest(userId: userId.toString(), clanId: clanId);
    try {
      final response = await _repository.endClan(data);

      state = state.copyWith(state: LoadState.success, data: response);
      onSuccess('Clan deleted successfully');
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

final endClanNotifier =
    NotifierProvider.autoDispose<EndClanNotifier, BaseState<EndClanResponse>>(
  EndClanNotifier.new,
);
