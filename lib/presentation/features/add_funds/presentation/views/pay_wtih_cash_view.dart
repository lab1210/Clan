import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/add_funds/presentation/widgets/cash_fund_details_widget.dart';
import 'package:my_clan/presentation/features/success_view/presentation/view/success_view.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class PayWithCashView extends ConsumerStatefulWidget {
  const PayWithCashView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PayWtihCashViewState();
}

class _PayWtihCashViewState extends ConsumerState<PayWithCashView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kGray100,
      appBar: CustomAppBar(
        title: 'Payment method',
        backgroundColor: AppColors.kGray100,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 31),
          child: ListView(
            children: [
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 33),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Fund Purse')
                        .textxlBold
                        .foregroundColor(AppColors.kDeepBlueMain),
                    const SizedBox(height: 8),
                    Text(
                      'Fund your purse through bank transfer using the details below',
                    ).textxsMedium.foregroundColor(AppColors.kGrey600),
                    gapH24,
                    CashFundDetailsWidget(
                      icon: 'assets/icons/bank.svg',
                      subIcon: 'assets/icons/copy.svg',
                      title: 'Bank Name',
                      subTitle: 'First Bank of Nigeria',
                    ),
                    gapH16,
                    CashFundDetailsWidget(
                      icon: 'assets/icons/barcode.svg',
                      subIcon: 'assets/icons/copy.svg',
                      title: 'Account Number',
                      hasIcon: true,
                      subTitle: '1234567890',
                    ),
                    gapH16,
                    CashFundDetailsWidget(
                      icon: 'assets/icons/user.svg',
                      subIcon: 'assets/icons/copy.svg',
                      title: 'Beneficiary',
                      subTitle: 'John Doe',
                    ),
                  ],
                ),
              ),
              gapH104,
              gapH104,
              CustomAppButton(
                  text: 'Done',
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
        ),
      ),
    );
  }
}
