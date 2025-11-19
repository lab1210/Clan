import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_response.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ClanCreatedPage extends ConsumerStatefulWidget {
  const ClanCreatedPage({
    super.key,
    required this.myClanList,
  });
  final List<MyClanListData> myClanList;

  @override
  ConsumerState<ClanCreatedPage> createState() => _ClanCreatedPageState();
}

class _ClanCreatedPageState extends ConsumerState<ClanCreatedPage> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: widget.myClanList.length,
        itemBuilder: (_, index) {
          final data = widget.myClanList[index];
          return Column(
            children: [
              MyClanListWidget(
                myClanListData: data,
              ),
              gapH16,
            ],
          );
        });
  }
}

class MyClanListWidget extends StatelessWidget {
  const MyClanListWidget({super.key, required this.myClanListData});
  final MyClanListData myClanListData;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          AppRoutes.clanDetails.name,
          extra: {
            'clanData': myClanListData,
          },
        );
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.kWhiteGrey,
            border: Border.all(color: AppColors.kLightBlue)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(myClanListData.thriftName ?? 'N/A')
                        .textmdBold
                        .foregroundColor(
                          AppColors.primaryColor,
                        ),
                    // Text('Clan Weekly').textxxsMedium.foregroundColor(
                    //       AppColors.kGray400,
                    //     ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_forward,
                    color: AppColors.primaryColor,
                  ),
                )
              ],
            ),
            gapH8,
            Text('Group target').textxxsMedium.foregroundColor(
                  AppColors.kGray400,
                ),
            Text(myClanListData.thriftContributionAmounts ?? '')
                .textxsBold
                .foregroundColor(
                  AppColors.primaryColor,
                ),
            gapH8,
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text('Completed').textxxsRegular.foregroundColor(
            //           AppColors.kGreen,
            //         ),
            //     Text('100%').textxxsRegular.foregroundColor(
            //           AppColors.kGreen,
            //         ),
            //   ],
            // ),
            // gapH8,
            // Container(
            //   height: 2,
            //   width: double.infinity,
            //   decoration: BoxDecoration(color: AppColors.kGreen),
            // )
          ],
        ),
      ),
    );
  }
}
