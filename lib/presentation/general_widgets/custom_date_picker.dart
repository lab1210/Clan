import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class CustomDatePicker extends StatelessWidget {
  const CustomDatePicker(
      {super.key, this.title, required this.date, this.onTap});
  final String? title;
  final String date;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title?.isNotEmpty ?? false)
            Text(title ?? '').textmdMedium.foregroundColor(
                  AppColors.kGrey700,
                ),
          if (title?.isNotEmpty ?? false) gapH8,
          Container(
            height: MediaQuery.sizeOf(context).height * 0.057,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                width: 1.5,
                color: AppColors.kGrey,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  date,
                ).textxsSemibold.foregroundColor(AppColors.kHintText),
                SvgPicture.asset('assets/icons/calendar.svg'),
              ],
            ),
          )
        ],
      ),
    );
  }
}
