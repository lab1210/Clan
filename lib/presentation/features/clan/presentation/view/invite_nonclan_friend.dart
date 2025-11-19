import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_search_field_widget.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';
import 'package:my_clan/utils/tools/app_tools.dart';

class InviteNonclanFriend extends ConsumerStatefulWidget {
  const InviteNonclanFriend({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _InviteNonclanFriendState();
}

class _InviteNonclanFriendState extends ConsumerState<InviteNonclanFriend> {
  final _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Invite Friends'),
      body: SafeArea(
          child: Padding(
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
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 35),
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
              ],
            ),
          ],
        ),
      )),
    );
  }
}
