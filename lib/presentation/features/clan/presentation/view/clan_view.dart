import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_response.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/get_my_clan_list_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_appbar.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_list_section.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/empty_clan_widget.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/wallet_balance_section.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/theme/theme.dart';

class ClanView extends ConsumerStatefulWidget {
  const ClanView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ClanViewState();
}

class _ClanViewState extends ConsumerState<ClanView> {
  LoginResponse? profile;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(getMyClanListNotifier.notifier).getMyClanList();
    });
    getUserData();
    super.initState();
  }

  getUserData() async {
    profile = await SecureStorageService().getStoredProfile();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final myClanList =
        ref.watch(getMyClanListNotifier.select((v) => v.data ?? []));
    return Scaffold(
      appBar: ClanAppbar(
        userName: profile?.fullName ?? '',
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
        child: Column(
          children: [
            WalletBalanceSection(),
            gapH16,
            myClanList.isEmpty
                ? Center(child: EmptyClanWidget())
                : Expanded(
                    child: ClanListSection(
                    myClanList: myClanList,
                  )),
          ],
        ),
      )),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        onPressed: () {
          // Add your action here

          context.pushNamed(AppRoutes.createClan.name);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
