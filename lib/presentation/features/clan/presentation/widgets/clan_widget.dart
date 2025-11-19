import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ClanWidget extends StatelessWidget {
  const ClanWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(AppRoutes.clanDetails.name);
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
                    Text('Deborah’s Clan').textmdBold.foregroundColor(
                          AppColors.primaryColor,
                        ),
                    Text('Clan Weekly').textxxsMedium.foregroundColor(
                          AppColors.kGray400,
                        ),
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
            Text('N500,000.00').textxsBold.foregroundColor(
                  AppColors.primaryColor,
                ),
            gapH8,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Completed').textxxsRegular.foregroundColor(
                      AppColors.kGreen,
                    ),
                Text('100%').textxxsRegular.foregroundColor(
                      AppColors.kGreen,
                    ),
              ],
            ),
            gapH8,
            Container(
              height: 2,
              width: double.infinity,
              decoration: BoxDecoration(color: AppColors.kGreen),
            )
          ],
        ),
      ),
    );
  }
}
