import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final String? labelText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final int? maxLength;
  final int? maxLines;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputAction? textInputAction;
  final double? borderRadius;
  final String? textButton;
  final Color? bgColor;
  final bool? isEnable;
  final List<TextInputFormatter>? inputFormatters;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.labelText,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
    this.bgColor = Colors.transparent,
    this.prefixIcon,
    this.validator,
    this.onChanged,
    this.textInputAction,
    this.maxLength,
    this.borderRadius,
    this.textButton,
    this.maxLines = 1,
    this.inputFormatters,
    this.isEnable = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText?.isNotEmpty ?? labelText != null)
          Column(
            children: [
              Text(labelText ?? '').textmdMedium.foregroundColor(
                    AppColors.kGrey800,
                  ),
              gapH8,
            ],
          ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius ?? 6),
            color: bgColor,
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            textInputAction: textInputAction,
            inputFormatters: inputFormatters,
            validator: validator,
            onChanged: onChanged,
            maxLength: maxLength,
            maxLines: maxLines,
            enabled: isEnable,
            style: TextStyle(
              color: AppColors.kDark,
              fontSize: 15,
              fontFamily: GoogleFonts.manrope().fontFamily,
            ),
            decoration: InputDecoration(
              isDense: true,
              counter: const Offstage(),
              hintText: hintText,
              hintStyle: TextStyle(
                  color: AppColors.kHintText,
                  fontSize: 15,
                  fontFamily: GoogleFonts.manrope().fontFamily),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 6),
                borderSide: const BorderSide(color: AppColors.kGrey),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 6),
                borderSide: const BorderSide(color: AppColors.kGrey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 6),
                borderSide: const BorderSide(color: AppColors.kGrey),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 6),
                borderSide: const BorderSide(color: Colors.red),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 6),
                borderSide: const BorderSide(color: Colors.red),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
            ),
          ),
        )
      ],
    );
  }
}
