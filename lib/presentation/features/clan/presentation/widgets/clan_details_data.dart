import 'package:flutter/material.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ClanDetailsData extends StatelessWidget {
  const ClanDetailsData(
      {super.key, required this.title, required this.subTitle});
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 11, left: 15, bottom: 11, right: 41),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(width: 1, color: AppColors.gray200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title).textxsMedium.foregroundColor(
                AppColors.kGrey400,
              ),
          gapH4,
          Text(subTitle).textmdBold.foregroundColor(
                AppColors.kGrey800,
              ),
        ],
      ),
    );
  }
}
