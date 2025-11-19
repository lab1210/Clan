import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/chat/presentation/pages/clan_group_chat_page.dart';
import 'package:my_clan/presentation/features/chat/presentation/pages/clan_members_page.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ChatView extends ConsumerStatefulWidget {
  const ChatView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatViewState();
}

class _ChatViewState extends ConsumerState<ChatView>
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
      appBar: CustomAppBar(title: 'Members'),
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
                  Text('Clan Members').textsmSemibold,
                  Text('Clan Group Chat').textsmSemibold,
                ],
              ),
            ),
            gapH16,
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  ClanMembersPage(),
                  ClanGroupChatPage(),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
