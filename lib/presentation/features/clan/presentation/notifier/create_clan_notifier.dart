import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/exceptions/message_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/create_clan_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/create_clan_response.dart';
import 'package:my_clan/presentation/features/clan/data/repository/create_clan_repo.dart';
import 'package:my_clan/utils/enums.dart';

import '../../../../../config/base_state.dart';

class CreateClanNotifier
    extends AutoDisposeNotifier<BaseState<CreateClanResponse>> {
  CreateClanNotifier();

  late CreateClanRepository _repository;

  @override
  BaseState<CreateClanResponse> build() {
    _repository = ref.read(createClanRepositoryProvider);
    return BaseState.initial();
  }

  Future<void> createClan({
    required CreateClanRequest request,
    required void Function(String error) onError,
    required void Function(String message, String clanId) onSuccess,
  }) async {
    state = state.copyWith(state: LoadState.loading);

    try {
      final response = await _repository.createClan(request);

      state = state.copyWith(state: LoadState.success, data: response);
      onSuccess(response.message ?? '', response.clanId ?? '');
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

final createClanNotifier = NotifierProvider.autoDispose<CreateClanNotifier,
    BaseState<CreateClanResponse>>(
  CreateClanNotifier.new,
);
