import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_options_widget.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/invite_bottom_sheet_widget.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/invite_media_widget.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_search_field_widget.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';
import 'package:my_clan/utils/tools/app_tools.dart';

class InviteFriendsView extends StatefulWidget {
  const InviteFriendsView({super.key, required this.clanId});
  final String clanId;

  @override
  State<InviteFriendsView> createState() => _InviteFriendsViewState();
}

class _InviteFriendsViewState extends State<InviteFriendsView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Invite Friends'),
      body: SafeArea(
          child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 25),
            child: ListView(
              children: [
                Column(
                  children: [
                    CustomSearchFieldWidget(
                      labelText: 'Search for member on MyClan',
                      controller: _searchController,
                      hintText: 'Enter Purse ID or Phone Number',
                    ),
                    Image.asset('assets/images/invite_image.png'),
                    Text('Share Clan Link with a friend.')
                        .textmdSemibold
                        .foregroundColor(AppColors.black),
                    InkWell(
                      onTap: () {
                        AppTools.copyToClipboard(
                            'http://www.clan.com/eue/rurn/rkrk');
                        context.showToast(
                          message: 'Copied to clipboard',
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('http://www.clan.com/eue/rurn/rkrk')
                              .textmdMedium
                              .foregroundColor(AppColors.primaryColor),
                          gapW4,
                          SvgPicture.asset('assets/icons/copy.svg'),
                        ],
                      ),
                    ),
                    gapH32,
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 12, horizontal: 35),
                      margin: EdgeInsets.symmetric(horizontal: 90),
                      decoration: BoxDecoration(
                        color: AppColors.kLightBlue25,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('assets/icons/link.svg'),
                          gapW12,
                          Text('Share Link')
                              .textmdSemibold
                              .foregroundColor(AppColors.primaryColor)
                        ],
                      ),
                    ),
                    gapH48,
                    gapH12,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(inviteTypes.length, (index) {
                        final data = inviteTypes[index];
                        return Row(
                          children: [
                            InviteMediaWidget(
                              icon: data['icon'],
                              text: data['text'],
                              color: data['color'],
                            ),
                            gapW16,
                          ],
                        );
                      }),
                    )
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: MediaQuery.sizeOf(context).width,
              padding: EdgeInsets.symmetric(horizontal: 51, vertical: 8),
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
                        widget.clanId,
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
      context.pushNamed(AppRoutes.inviteNonClanFriends.name);

      break;
    case 2:
      context.pushNamed(AppRoutes.chatView.name);
    default:
      return SizedBox.shrink();
  }
}

final List<Map<String, dynamic>> inviteTypes = [
  {
    "icon": "assets/icons/whatsapp.svg",
    "text": "Whatsapp",
    "color": AppColors.green
  },
  {
    "icon": "assets/icons/call.svg",
    "text": "Contact",
    "color": AppColors.blue700
  },
];

final List<Map<String, dynamic>> bottomNavItems = [
  {
    "icon": "assets/icons/options.svg",
    "text": "Options",
  },
  {
    "icon": "assets/icons/add_user.svg",
    "text": "Add Member",
  },
  {
    "icon": "assets/icons/chat.svg",
    "text": "Chat",
  },
];
