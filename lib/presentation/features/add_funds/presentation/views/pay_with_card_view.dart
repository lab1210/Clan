import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/success_view/presentation/view/success_view.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class PayWithCardView extends StatefulWidget {
  const PayWithCardView({super.key});

  @override
  State<PayWithCardView> createState() => _PayWithCardViewState();
}

class _PayWithCardViewState extends State<PayWithCardView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Cards'),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 31),
        child: ListView(
          children: [
            CardWidget(),
            gapH104,
            gapH104,
            gapH104,
            gapH104,
            CustomAppButton(
                text: 'Pay',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SuccessView(
                        message: 'Funded Successfully',
                        description:
                            'You have successfully funded your personal purse',
                      ),
                    ),
                  );
                })
          ],
        ),
      )),
    );
  }
}

class CardWidget extends StatelessWidget {
  const CardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 48),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: AppColors.backgroundBlur),
                  child: Text('Default')
                      .textmdRegular
                      .foregroundColor(AppColors.kWhite),
                ),
                SizedBox(
                    height: 34.h,
                    child: Image.asset('assets/images/master_card.png'))
              ],
            ),
          ),
          gapH24,
          CardNumberWidget(),
          gapH24,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cardholder name')
                      .textxsRegular
                      .foregroundColor(AppColors.kGray400),
                  gapH4,
                  Text('John Doe')
                      .textmdMedium
                      .foregroundColor(AppColors.kWhite)
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Expiry date')
                      .textxsRegular
                      .foregroundColor(AppColors.kGray400),
                  gapH4,
                  Text('08/29').textmdMedium.foregroundColor(AppColors.kWhite)
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}

class CardNumberWidget extends StatelessWidget {
  const CardNumberWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
          ],
        ),
        gapW12,
        Row(
          children: [
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
          ],
        ),
        gapW12,
        Row(
          children: [
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
            gapW4,
            CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.kWhite,
            ),
          ],
        ),
        gapW12,
        Text('0042').textmdMedium.foregroundColor(
              AppColors.kWhite,
            )
      ],
    );
  }
}
