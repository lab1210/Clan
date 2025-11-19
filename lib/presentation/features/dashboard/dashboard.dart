import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/presentation/features/clan/presentation/view/clan_view.dart';
import 'package:my_clan/presentation/features/dashboard/widget/bottom_nav_bar.dart';
import 'package:my_clan/presentation/features/profile/presentation/view/profile_view.dart';
import 'package:my_clan/presentation/features/purse/presentation/view/purse_view.dart';
import 'package:my_clan/presentation/features/updates/presentation/view/updates_view.dart';

class DashBoard extends ConsumerWidget {
  const DashBoard({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: IndexedStack(
        index: ref.watch(currentIndexProvider),
        children: [
          ClanView(),
          PurseView(),
          UpdatesView(),
          ProfileView(),
        ],
      ),
      bottomNavigationBar: BottomNavWidget(),
    );
  }
}
