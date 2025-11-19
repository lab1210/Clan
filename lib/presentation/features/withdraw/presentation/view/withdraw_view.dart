import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/presentation/features/success_view/presentation/view/success_view.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_dropdown.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/theme/theme.dart';

class WithdrawView extends ConsumerStatefulWidget {
  const WithdrawView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WithdrawViewState();
}

class _WithdrawViewState extends ConsumerState<WithdrawView> {
  final ValueNotifier<bool> _isEnabled = ValueNotifier(false);

  late TextEditingController _accountNumberController;
  late TextEditingController _amountController;
  late TextEditingController _pinController;

  @override
  void initState() {
    super.initState();
    _accountNumberController = TextEditingController()
      ..addListener(_validateInput);

    _amountController = TextEditingController()..addListener(_validateInput);
    _pinController = TextEditingController()..addListener(_validateInput);
  }

  void _validateInput() {
    _isEnabled.value = _accountNumberController.text.isNotEmpty &&
        _amountController.text.isNotEmpty &&
        _pinController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _accountNumberController.dispose();
    _amountController.dispose();
    _pinController.dispose();

    super.dispose();
  }

  String? _selectedIndex;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Withdrawal'),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            Text(
              'Pull money from your Purse into \nyour bank account',
              textAlign: TextAlign.center,
            ).textxsMedium.foregroundColor(
                  AppColors.kGray400,
                ),
            gapH24,
            CustomDropdown(
              value: _selectedIndex,
              label: 'Bank Name',
              hintText: 'Select bank',
              items: bankList
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedIndex = value;
                });
              },
            ),
            gapH24,
            CustomTextField(
              controller: _accountNumberController,
              hintText: '00111222333',
              labelText: 'Account Number',
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            gapH24,
            CustomTextField(
              controller: _amountController,
              hintText: 'N100,000',
              labelText: 'Amount',
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              keyboardType: TextInputType.number,
            ),
            gapH24,
            CustomTextField(
              obscureText: true,
              controller: _pinController,
              maxLength: 4,
              hintText: '****',
              labelText: 'Transaction PIN',
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              keyboardType: TextInputType.number,
            ),
            gapH64,
            gapH24,
            Row(
              children: [
                Expanded(
                  child: CustomAppButton(
                    hasBorder: true,
                    borderColor: AppColors.kError,
                    textColor: AppColors.kError,
                    backgroundColor: Colors.transparent,
                    text: 'Cancel',
                    onPressed: () {
                      context.pop();
                    },
                  ),
                ),
                gapW24,
                Expanded(
                  child: ValueListenableBuilder(
                      valueListenable: _isEnabled,
                      builder: (context, r, c) {
                        return CustomAppButton(
                          isEnabled: r,
                          text: 'Proceed',
                          onPressed: () {
                            if (_selectedIndex == null) {
                              context.showError(
                                  message: 'Please select a bank');

                              return;
                            }
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SuccessView(
                                  message: 'Funds Transfer Successful',
                                  description:
                                      'You have successfully transferred funds from your purse.',
                                ),
                              ),
                            );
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

final List<String> bankList = [
  'Zenith',
  'First Bank',
  'Eco Bank',
];
