import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_response.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/get_my_clan_list_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_created_page.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_joined_page.dart';
import 'package:my_clan/theme/theme.dart';

class ClanListSection extends ConsumerStatefulWidget {
  const ClanListSection({
    super.key,
    required this.myClanList,
  });
  final List<MyClanListData> myClanList;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClanListSectionState();
}

class _ClanListSectionState extends ConsumerState<ClanListSection>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(getMyClanListNotifier.notifier).getMyClanList();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
              Text('Clan Created').textsmSemibold,
              Text('Clan Joined').textsmSemibold,
            ],
          ),
        ),
        gapH16,
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              ClanCreatedPage(
                myClanList: widget.myClanList,
              ),
              ClanJoinedPage(),
            ],
          ),
        )
      ],
    );
  }
}
