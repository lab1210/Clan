import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/theme.dart';

class CashFundDetailsWidget extends StatelessWidget {
  const CashFundDetailsWidget(
      {super.key,
      required this.icon,
      this.subIcon,
      required this.title,
      required this.subTitle,
      this.hasIcon});
  final String icon;
  final String? subIcon;
  final String title;
  final String subTitle;
  final bool? hasIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              shape: BoxShape.circle, color: AppColors.kLightPurple),
          child: SvgPicture.asset(icon),
        ),
        gapW12,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title).textxsBold.foregroundColor(
                  AppColors.kDeepBlue,
                ),
            gapH4,
            Row(
              children: [
                Text(subTitle).textmdMedium.foregroundColor(
                      AppColors.kGrey700,
                    ),
                if (hasIcon ?? false) ...[
                  gapW8,
                  SvgPicture.asset(
                    subIcon ?? 'assets/icons/copy.svg',
                  ),
                ]
              ],
            ),
          ],
        )
      ],
    );
  }
}
