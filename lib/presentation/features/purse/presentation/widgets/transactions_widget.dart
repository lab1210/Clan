import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/theme.dart';

class TransactionsWidget extends StatelessWidget {
  const TransactionsWidget(
      {super.key,
      required this.containerColor,
      required this.iconColor,
      required this.title,
      required this.textColor,
      required this.amount,
      required this.subTitle});
  final Color containerColor;
  final Color iconColor;
  final Color textColor;
  final String title;
  final String subTitle;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: containerColor,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset('assets/icons/bill.svg'),
            ),
            gapW20,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title).textxsBold.foregroundColor(
                      AppColors.textColor,
                    ),
                gapH8,
                Text(subTitle).textxxsRegular.foregroundColor(
                      AppColors.kGray500,
                    ),
              ],
            )
          ],
        ),
        Text(amount).textxsMedium.foregroundColor(textColor)
      ],
    );
  }
}
