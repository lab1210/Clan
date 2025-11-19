import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ClanActivitiesWidget extends StatelessWidget {
  const ClanActivitiesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: AppColors.kGray100),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(right: 16),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryColor.withValues(alpha: 0.1),
            ),
            child: SvgPicture.asset(
              'assets/icons/notification.svg',
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('New Clan Member').textmdBold.foregroundColor(
                    AppColors.primaryColor,
                  ),
              gapH4,
              Text('1 day ago   |   09:24 AM').textxsMedium.foregroundColor(
                    AppColors.kGray500,
                  ),
              gapH16,
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.7,
                child: Text(
                        'Alice Jacobs (Executive Producer at Airtel) has joined Deborah’s clan')
                    .textxsMedium
                    .foregroundColor(
                      AppColors.kGray700,
                    ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
