import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/exceptions/message_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_clan_list_type_response.dart';
import 'package:my_clan/presentation/features/clan/data/repository/get_clan_list_repo.dart';
import 'package:my_clan/utils/enums.dart';

import '../../../../../config/base_state.dart';

class GetAllPlansNotifier
    extends AutoDisposeNotifier<BaseState<List<ThriftData>>> {
  GetAllPlansNotifier();

  late GetClanListTypeRepository _repository;

  @override
  BaseState<List<ThriftData>> build() {
    _repository = ref.read(getClanListTypeRepositoryProvider);
    return BaseState.initial();
  }

  Future<void> getClanListType() async {
    state = state.copyWith(state: LoadState.loading);

    try {
      // Get the RegisterResponse directly from the repository
      final response = await _repository.getClanListType();

      state = state.copyWith(state: LoadState.success, data: response);
    } catch (e) {
      state = state.copyWith(state: LoadState.error);

      if (e is MessageException) {
        //  onError(e.toString());
      } else {
        // onError(e.toString());
      }
    }
  }
}

final getClanListTypeNotifier = NotifierProvider.autoDispose<
    GetAllPlansNotifier, BaseState<List<ThriftData>>>(
  GetAllPlansNotifier.new,
);
