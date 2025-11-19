import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/settings/presentation/widgets/card_account_widget.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class SettingsView extends ConsumerStatefulWidget {
  const SettingsView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SettingsViewState();
}

class _SettingsViewState extends ConsumerState<SettingsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Settings'),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            Text(
              'Add or change card and bank details',
              textAlign: TextAlign.center,
            ).textxsMedium.foregroundColor(
                  AppColors.kGray400,
                ),
            gapH20,
            Text('Cards & Accounts').textmdBold.foregroundColor(
                  AppColors.primaryColor,
                ),
            gapH16,
            CardAccountWidget(
              icon: 'assets/icons/card.svg',
              title: 'Debit Card',
              subTitle: 'John Doe (***** 0042)',
            ),
            gapH16,
            Divider(
              color: AppColors.gray200,
            ),
            gapH16,
            CardAccountWidget(
              icon: 'assets/icons/money.svg',
              title: 'Bank Account',
              subTitle: 'Zenith Bank (***** 2233)',
            ),
            gapH16,
            CardAccountOptionsWidget(
              icon: 'assets/icons/card.svg',
              title: 'Add Debit Card',
            ),
            gapH8,
            CardAccountOptionsWidget(
              icon: 'assets/icons/money.svg',
              title: 'Add Bank Account',
            ),
            gapH8,
            CardAccountOptionsWidget(
              icon: 'assets/icons/money.svg',
              title: 'Set Withdrawal Account',
            ),
          ],
        ),
      )),
    );
  }
}

class CardAccountOptionsWidget extends StatelessWidget {
  const CardAccountOptionsWidget(
      {super.key, required this.icon, required this.title});
  final String icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 8,
        bottom: 8,
        left: 15,
        right: 24,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.kWhite,
        border: Border.all(
          color: AppColors.kGray100,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.kDeepBlue25,
                ),
                child: SvgPicture.asset(icon),
              ),
              gapW12,
              Text(title).textmdMedium.foregroundColor(
                    AppColors.kGray700,
                  )
            ],
          ),
          Icon(Icons.arrow_forward)
        ],
      ),
    );
  }
}
