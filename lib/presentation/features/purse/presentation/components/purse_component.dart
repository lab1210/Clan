import 'package:flutter/material.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/wallet_balance_section.dart';
import 'package:my_clan/theme/theme.dart';

class PurseComponent extends StatelessWidget {
  const PurseComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Purse').textxlBold.foregroundColor(
                AppColors.kWhite,
              ),
          gapH12,
          WalletBalanceSection(),
        ],
      ),
    );
  }
}
