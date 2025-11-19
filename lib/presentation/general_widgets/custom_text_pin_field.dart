import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:pinput/pinput.dart';

class CustomTextPinField extends StatelessWidget {
  const CustomTextPinField({super.key, required this.controller, this.length});
  final TextEditingController controller;
  final int? length;

  @override
  Widget build(BuildContext context) {
    return Pinput(
      controller: controller,
      length: length ?? 4,
      keyboardType: TextInputType.number,
      defaultPinTheme: PinTheme(
        margin: EdgeInsets.symmetric(horizontal: 5),
        width: 45,
        height: 45,
        textStyle: Theme.of(context).textTheme.headlineLarge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.kGrey),
        ),
      ),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }
}
