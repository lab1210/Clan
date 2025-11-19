import 'package:flutter/material.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ClanMembersPaymentWidget extends StatelessWidget {
  const ClanMembersPaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundImage: AssetImage('assets/images/clan_image.png'),
        ),
        gapW12,
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Nala Davis').textsmMedium.foregroundColor(
                        AppColors.kGrey700,
                      ),
                  gapH4,
                  Text('488494940903').textxsMedium.foregroundColor(
                        AppColors.kGrey400,
                      ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('N50,000.00').textsmBold.foregroundColor(
                        AppColors.primaryColor,
                      ),
                  gapH4,
                  Text('15/08/2018 | 02:20PM').textxxsMedium.foregroundColor(
                        AppColors.kDeepBlue200,
                      ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
