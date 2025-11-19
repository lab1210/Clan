import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/theme.dart';

class ProfileDetailsWidget extends StatelessWidget {
  const ProfileDetailsWidget(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.icon,
      this.hasDivider = true});
  final String title;
  final String subTitle;
  final String icon;
  final bool? hasDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title).textxsBold.foregroundColor(AppColors.primaryColor),
                gapH4,
                Text(subTitle).textmdMedium.foregroundColor(AppColors.kGrey600)
              ],
            ),
            SvgPicture.asset(icon),
          ],
        ),
        gapH12,
        if (hasDivider == true)
          const Divider(
            color: AppColors.kGrey200,
            thickness: 1,
          ),
      ],
    );
  }
}
