import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class FundPurseView extends StatefulWidget {
  const FundPurseView({super.key});

  @override
  State<FundPurseView> createState() => _FundPurseViewState();
}

class _FundPurseViewState extends State<FundPurseView> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kGray100,
      appBar: CustomAppBar(
        title: 'Payment method',
        backgroundColor: AppColors.kGray100,
      ),
      body: SafeArea(
          child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 44),
            child: Text(
              'Please verify the accuracy of your information before selecting a payment method.',
              textAlign: TextAlign.center,
            ).textxsMedium.foregroundColor(AppColors.kGray400),
          ),
          gapH40,
          Column(
            children: List.generate(
              fundPurseTypes.length,
              (index) {
                final item = fundPurseTypes[index];
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.gray200,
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
                                  child: SvgPicture.asset(item['icon']),
                                ),
                                gapW20,
                                Text(
                                  item['title'],
                                ).textmdMedium.foregroundColor(
                                      AppColors.kGrey700,
                                    ),
                              ],
                            ),
                            Container(
                                height: 24,
                                width: 24,
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.kDeepBlueMain,
                                  ),
                                ),
                                child: _selectedIndex == index
                                    ? Container(
                                        height: 10,
                                        width: 10,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: _selectedIndex == index
                                              ? AppColors.kDeepBlueMain
                                              : Colors.transparent,
                                        ),
                                      )
                                    : SizedBox.shrink()),
                          ],
                        ),
                      ),
                    ),
                    gapH12,
                  ],
                );
              },
            ),
          ),
          gapH104,
          gapH104,
          gapH104,
          gapH104,
          CustomAppButton(
            textColor: AppColors.kWhite,
            text: 'Proceed to payment',
            onPressed: () {
              navigateToPayment(_selectedIndex, context);
            },
          )
        ],
      )),
    );
  }
}

navigateToPayment(int index, BuildContext context) {
  switch (index) {
    case 0:
      context.pushNamed(AppRoutes.fundWithCardView.name);
    case 1:
      context.pushNamed(AppRoutes.payWithCash.name);
    default:
      return SizedBox.shrink();
  }
}

final List<Map<String, dynamic>> fundPurseTypes = [
  {
    "title": "Pay with Card",
    "icon": "assets/icons/card.svg",
  },
  {
    "title": "Pay with Transfer",
    "icon": "assets/icons/money.svg",
  },
];
