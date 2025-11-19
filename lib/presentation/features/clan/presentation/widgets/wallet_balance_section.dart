import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class WalletBalanceSection extends StatelessWidget {
  const WalletBalanceSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 21, right: 10, top: 13),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Purse ID: 48588594043',
              ).textxsMedium.foregroundColor(AppColors.kWhite),
              gapH24,
              Text(
                'Available Balance',
              ).textxsSemibold.foregroundColor(AppColors.kDeepBlue),
              //₦0

              Row(
                children: [
                  Text(
                    'N0',
                  ).displayxxsBold.foregroundColor(AppColors.kWhite),
                  gapW4,
                  Icon(Icons.visibility_off_outlined, color: AppColors.kWhite),
                ],
              ),
              gapH24,
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppRoutes.fundPurse.name);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.kWhite,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text('Fund Your Purse')
                      .textxsSemibold
                      .foregroundColor(AppColors.kDeepBlue500),
                ),
              ),
              gapH16,
            ],
          ),
          Image.asset(
            'assets/images/wallet_image.png',
            width: 110,
            height: 100,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
