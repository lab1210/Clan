import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class SuccessfulClanEndWidget extends StatelessWidget {
  const SuccessfulClanEndWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/icons/information.svg'),
          gapH8,
          Text('Clan Ended Successfully').textxlSemibold.foregroundColor(
                AppColors.primaryColor,
              ),
          gapH24,
          CustomAppButton(
            text: 'Close',
            backgroundColor: AppColors.kError,
            onPressed: () {
              Navigator.pop(context);
            },
            textColor: AppColors.kWhite,
          ),
        ],
      ),
    );
  }
}
