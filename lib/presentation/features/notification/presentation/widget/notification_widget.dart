import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/theme.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.kDeepBlue25,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset('assets/icons/notification.svg'),
        ),
        gapW16,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fund Transfer')
                .textmdBold
                .foregroundColor(AppColors.primaryColor),
            gapH4,
            Text('1 day ago   |   09:24 AM')
                .textsmMedium
                .foregroundColor(AppColors.kGray500),
            gapH4,
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.7,
              child: Text(
                      'N500,000 has been sent to your account (Zenith Bank (***** 2233)')
                  .textxsMedium
                  .foregroundColor(AppColors.kGray700),
            ),
          ],
        ),
      ],
    );
  }
}
