import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class CardAccountWidget extends StatelessWidget {
  const CardAccountWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
  });
  final String icon;
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.kDeepBlue25,
          ),
          child: SvgPicture.asset(icon),
        ),
        gapW20,
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title).textxsSemibold.foregroundColor(
                        AppColors.kDeepBlueMain,
                      ),
                  Text(subTitle).textxxsSemibold.foregroundColor(
                        AppColors.kGrey700,
                      ),
                ],
              ),
              SvgPicture.asset('assets/icons/delete.svg')
            ],
          ),
        )
      ],
    );
  }
}
