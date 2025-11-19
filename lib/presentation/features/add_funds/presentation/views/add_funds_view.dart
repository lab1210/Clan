import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_dropdown.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/theme/theme.dart';

class AddFundsView extends ConsumerStatefulWidget {
  const AddFundsView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddFundsViewState();
}

class _AddFundsViewState extends ConsumerState<AddFundsView> {
  final ValueNotifier<bool> _isEnabled = ValueNotifier(false);

  late TextEditingController _amountController;
  String? _selectedPaymentType;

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
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(title: 'Add Funds'),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Text('What amount of money do you want to add?')
                .textxsMedium
                .foregroundColor(
                  AppColors.kGray400,
                ),
            gapH40,
            CustomTextField(
              controller: _amountController,
              hintText: 'e.g. N30,000.00',
              labelText: 'Amount',
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            gapH24,
            CustomDropdown(
              value: _selectedPaymentType,
              label: 'Payment Method',
              items: paymentMethod
                  .map((e) => DropdownMenuItem<String>(
                      value: e['title'],
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xffEDEDFF)),
                            child: SvgPicture.asset(e['icon']),
                          ),
                          gapW20,
                          Text(e['title']).textmdRegular.foregroundColor(
                                AppColors.kGray700,
                              )
                        ],
                      )))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedPaymentType = value;
                });
              },
            ),
            gapH104,
            gapH104,
            gapH104,
            Row(
              children: [
                Expanded(
                  child: CustomAppButton(
                    text: 'Cancel',
                    onPressed: () {
                      context.pop();
                    },
                    borderColor: AppColors.kGray400,
                    hasBorder: true,
                    backgroundColor: Colors.transparent,
                    textColor: AppColors.primaryColor,
                  ),
                ),
                gapW12,
                Expanded(
                  child: ValueListenableBuilder(
                      valueListenable: _isEnabled,
                      builder: (context, r, c) {
                        return CustomAppButton(
                          isEnabled: r,
                          textColor: r ? AppColors.kWhite : AppColors.kGray400,
                          text: 'Proceed',
                          onPressed: () {
                            if (_selectedPaymentType == null) {
                              context.showError(
                                  message: 'Kindly select payment method');
                              return;
                            }
                            _selectedPaymentType == 'Pay with Card'
                                ? context.pushNamed(AppRoutes.payWithCard.name)
                                : context.pushNamed(AppRoutes.payWithCash.name);
                          },
                        );
                      }),
                ),
              ],
            )
          ],
        ),
      )),
    );
  }
}

final List<Map<String, dynamic>> paymentMethod = [
  {'title': 'Pay with Card', "icon": "assets/icons/card.svg"},
  {'title': 'Pay with Cash', "icon": "assets/icons/cash.svg"},
];
