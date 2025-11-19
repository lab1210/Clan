import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/features/purse/presentation/widgets/transactions_widget.dart';
import 'package:my_clan/theme/theme.dart';

class TransactionsComponent extends StatelessWidget {
  const TransactionsComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            gapH64,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
              decoration: BoxDecoration(
                color: AppColors.kWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  gapH20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Transactions')
                          .textxlBold
                          .foregroundColor(AppColors.kGrey700),
                      Text('View all')
                          .textxsSemibold
                          .foregroundColor(AppColors.primaryColor),
                    ],
                  ),
                  gapH24,
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.6,
                    child: ListView.builder(
                        physics: BouncingScrollPhysics(),
                        itemCount: 10,
                        itemBuilder: (_, index) {
                          return Column(
                            children: [
                              TransactionsWidget(
                                containerColor: Color(0xFFCCD9E4),
                                iconColor: AppColors.kDeepBlueMain,
                                title: 'Money Added',
                                subTitle: 'Jan 12, 2022  6:15PM',
                                amount: 'N30,000',
                                textColor: Color(0xff12B76A),
                              ),
                              gapH8,
                              if (index < 4)
                                Divider(
                                  color: AppColors.kLightPurple,
                                ),
                              gapH8,
                            ],
                          );
                        }),
                  )
                ],
              ),
            ),
          ],
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 30),
          padding: EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 40,
          ),
          decoration: BoxDecoration(
            color: AppColors.kWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.kLightPurple),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OptionsWidget(
                icon: 'assets/icons/top_up.svg',
                text: 'Top up',
                onTap: () {
                  context.pushNamed(AppRoutes.addFunds.name);
                },
              ),
              OptionsWidget(
                icon: 'assets/icons/withdraw.svg',
                text: 'Withdraw',
                onTap: () {
                  context.pushNamed(AppRoutes.withdrawView.name);
                },
              ),
              OptionsWidget(
                icon: 'assets/icons/settings.svg',
                text: 'Settings',
                onTap: () {
                  context.pushNamed(AppRoutes.settingsView.name);
                },
              ),
            ],
          ),
        )
      ],
    );
  }
}

class OptionsWidget extends StatelessWidget {
  const OptionsWidget(
      {super.key, required this.icon, required this.text, this.onTap});
  final String icon;
  final String text;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration:
                BoxDecoration(shape: BoxShape.circle, color: Color(0xffEDEDFF)),
            child: SvgPicture.asset(icon),
          ),
          gapH4,
          Text(text).textxsMedium.foregroundColor(
                AppColors.kGray700,
              )
        ],
      ),
    );
  }
}
