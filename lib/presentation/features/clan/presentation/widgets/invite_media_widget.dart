import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class InviteMediaWidget extends StatelessWidget {
  const InviteMediaWidget(
      {super.key, required this.color, required this.icon, required this.text});
  final Color color;
  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 64.h,
          width: 64.w,
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(24),
          ),
          child: SvgPicture.asset(icon),
        ),
        gapH8,
        Text(text).textxsRegular.foregroundColor(
              AppColors.kGrey800,
            )
      ],
    );
  }
}
