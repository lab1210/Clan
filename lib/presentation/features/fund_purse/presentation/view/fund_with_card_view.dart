import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class FundWithCardView extends StatefulWidget {
  const FundWithCardView({super.key});

  @override
  State<FundWithCardView> createState() => _FundWithCardViewState();
}

class _FundWithCardViewState extends State<FundWithCardView> {
  final ValueNotifier<bool> _isEnabled = ValueNotifier(false);

  late TextEditingController _amountController;

  @override
  void initState() {
    super.initState();

    _amountController = TextEditingController()..addListener(_validateInput);
  }

  void _validateInput() {
    _isEnabled.value = _amountController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _amountController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Payment method',
      ),
      body: SafeArea(
          child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 44),
            child: Text(
              'Please enter amount below',
              textAlign: TextAlign.center,
            ).textxsMedium.foregroundColor(AppColors.kGray400),
          ),
          gapH40,
          CustomTextField(
            controller: _amountController,
            hintText: 'Enter Amount',
            labelText: 'Amount',
          ),
          gapH104,
          gapH104,
          gapH104,
          gapH104,
          gapH104,
          ValueListenableBuilder(
              valueListenable: _isEnabled,
              builder: (context, r, c) {
                return CustomAppButton(
                  isEnabled: r,
                  textColor: AppColors.kWhite,
                  text: 'Pay',
                  onPressed: () {
                    context.pushNamed(AppRoutes.payWithCard.name);
                  },
                );
              })
        ],
      )),
    );
  }
}
