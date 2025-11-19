import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/updates/presentation/tabs/clan_activities.dart';
import 'package:my_clan/presentation/features/updates/presentation/tabs/messages.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class UpdatesView extends ConsumerStatefulWidget {
  const UpdatesView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _UpdatesViewState();
}

class _UpdatesViewState extends ConsumerState<UpdatesView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Updates',
        leading: SizedBox.shrink(),
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.03,
              child: TabBar(
                controller: _tabController,
                indicatorColor: AppColors.primaryColor,
                labelColor: AppColors.primaryColor,
                unselectedLabelColor: AppColors.kGray400,
                dividerColor: AppColors.kGray400,
                dividerHeight: 2,
                tabs: [
                  Text('Clan Activities').textsmSemibold,
                  Text('Messages').textsmSemibold,
                ],
              ),
            ),
            gapH16,
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  ClanActivities(),
                  Messages(),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
