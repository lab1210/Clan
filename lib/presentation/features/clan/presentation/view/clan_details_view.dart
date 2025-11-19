import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_response.dart';
import 'package:my_clan/presentation/features/clan/presentation/pages/contributors_page.dart';
import 'package:my_clan/presentation/features/clan/presentation/pages/defaulters_page.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_details_data.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_options_widget.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/invite_bottom_sheet_widget.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/target_member_section.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_icon_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ClanDetailsView extends ConsumerStatefulWidget {
  const ClanDetailsView({super.key, required this.myClanListData});
  final MyClanListData myClanListData;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClanDetailsViewState();
}

class _ClanDetailsViewState extends ConsumerState<ClanDetailsView>
    with SingleTickerProviderStateMixin {
  double targetAmount = 500000;
  int memberCount = 10;
  double progressPercentage = 80;
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.myClanListData;

    return Scaffold(
      appBar: CustomAppBar(title: data.thriftName ?? 'N/A'),
      body: SafeArea(
          child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: ListView(
              children: [
                TargetMembersSection(
                  progressPercentage: progressPercentage,
                  thriftAmount: data.thriftContributionAmounts ?? '',
                  thriftMembers: data.thriftTotalContributors ?? '',
                ),
                gapH20,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: ClanDetailsData(
                        title: 'Target per member',
                        subTitle:
                            'N${data.individualContributionAmounts ?? ''}',
                      ),
                    ),
                    gapW16,
                    Expanded(
                      child: ClanDetailsData(
                        title: 'Frequency',
                        subTitle: 'Monthly',
                      ),
                    ),
                  ],
                ),
                gapH12,
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                // Expanded(
                //   child: ClanDetailsData(
                //     title: 'Start Date',
                //     subTitle: AppTools.formatDate(data.startDate ?? ''),
                //   ),
                // ),
                // gapW16,
                // Expanded(
                //   child: ClanDetailsData(
                //     title: 'Withdrawal date',
                //     subTitle: AppTools.formatDate(data.endDate ?? ''),
                //   ),
                // ),
                //   ],
                // ),
                gapH16,
                CustomIconButton(
                    backgroundColor: AppColors.kLightBlue25,
                    textColor: AppColors.kDeepBlueMain,
                    text: 'Members',
                    icon: 'assets/icons/people.svg',
                    onPressed: () {
                      context.pushNamed(AppRoutes.chatView.name);
                    }),
                gapH16,
                TabBar(
                  controller: _tabController,
                  indicatorColor: AppColors.primaryColor,
                  labelColor: AppColors.primaryColor,
                  unselectedLabelColor: AppColors.kGray400,
                  dividerColor: AppColors.kGray400,
                  dividerHeight: 2,
                  tabs: [
                    Text('Contributors').textsmSemibold,
                    Text('Defaulters').textsmSemibold,
                  ],
                ),
                gapH16,
                SizedBox(
                  height: MediaQuery.sizeOf(context).height,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      ContributorsPage(),
                      DefaultersPage(),
                    ],
                  ),
                )
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: MediaQuery.sizeOf(context).width,
              padding: EdgeInsets.symmetric(horizontal: 135.5, vertical: 8),
              decoration: BoxDecoration(
                  color: AppColors.kWhite,
                  border: Border(
                    top: BorderSide(color: AppColors.gray300),
                  )),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(bottomNavItems.length, (index) {
                  final item = bottomNavItems[index];
                  return InviteBottomNavItemsWidget(
                    onTap: () {
                      bottomNavOptions(
                        index,
                        context,
                        data.thriftId ?? '',
                      );
                    },
                    icon: item['icon'],
                    text: item['text'],
                  );
                }),
              ),
            ),
          )
        ],
      )),
    );
  }

  bottomNavOptions(int index, BuildContext context, String clanId) {
    switch (index) {
      case 0:
        showModalBottomSheet(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
              topRight: Radius.circular(32),
              topLeft: Radius.circular(32),
            )),
            context: context,
            builder: (_) {
              return ClanOptionsWidget(
                clanId: clanId,
              );
            });

      case 1:
        context.pushNamed(AppRoutes.chatView.name);
      default:
        return SizedBox.shrink();
    }
  }
}

final List<Map<String, dynamic>> bottomNavItems = [
  {
    "icon": "assets/icons/options.svg",
    "text": "Options",
  },
  {
    "icon": "assets/icons/chat.svg",
    "text": "Chat",
  },
];
