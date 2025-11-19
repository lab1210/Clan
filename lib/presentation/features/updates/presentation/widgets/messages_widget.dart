import 'package:flutter/material.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class MessagesWidget extends StatelessWidget {
  const MessagesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage('assets/images/clan_image.png'),
                ),
                gapW12,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Deborah’s Clan').textmdMedium.foregroundColor(
                          AppColors.kGray700,
                        ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.7,
                      child: Text(
                        'Lucy Barney: Please can we pay up...',
                        overflow: TextOverflow.ellipsis,
                      ).textxsMedium.foregroundColor(
                            AppColors.kGray400,
                          ),
                    )
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('1.11 PM').textxsMedium.foregroundColor(
                      AppColors.primaryColor,
                    ),
                gapH4,
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Text('5').textxsMedium.foregroundColor(
                        AppColors.kWhite,
                      ),
                )
              ],
            )
          ],
        ),
        Divider(
          color: AppColors.gray200,
        )
      ],
    );
  }
}
