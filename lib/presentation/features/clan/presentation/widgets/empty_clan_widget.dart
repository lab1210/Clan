import 'package:flutter/material.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class EmptyClanWidget extends StatelessWidget {
  const EmptyClanWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text('No Clan yet').textxlBold.foregroundColor(
                AppColors.kGrey800,
              ),
          gapH8,
          Text(
            'When you join clans, you\n will see them here',
            textAlign: TextAlign.center,
          ).textmdRegular.foregroundColor(
                AppColors.kGray500,
              ),
        ],
      ),
    );
  }
}
