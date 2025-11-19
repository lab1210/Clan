import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/exceptions/message_exception.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_response.dart';
import 'package:my_clan/presentation/features/clan/data/repository/get_my_clan_list_repo.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/utils/enums.dart';

import '../../../../../config/base_state.dart';

class GetMyClanListNotifier
    extends AutoDisposeNotifier<BaseState<List<MyClanListData>>> {
  GetMyClanListNotifier();

  late GetMyClanListRepository _repository;
  final SecureStorageService _secureStorageService = SecureStorageService();

  @override
  BaseState<List<MyClanListData>> build() {
    _repository = ref.read(getMyClanListRepositoryProvider);
    return BaseState.initial();
  }

  Future<void> getMyClanList() async {
    state = state.copyWith(state: LoadState.loading);

    final userId = await _secureStorageService.readUserId();
    final data = GetMyClanListRequest(userId: userId.toString());
    try {
      // Get the RegisterResponse directly from the repository
      final response = await _repository.getMyClanList(data);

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

final getMyClanListNotifier = NotifierProvider.autoDispose<
    GetMyClanListNotifier, BaseState<List<MyClanListData>>>(
  GetMyClanListNotifier.new,
);
