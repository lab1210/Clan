import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class CustomDropdown<T> extends StatelessWidget {
  final T? value;
  final List<DropdownMenuItem<T>>? items;
  final String hintText;
  final String? label;
  final ValueChanged<T?>? onChanged;
  final double borderRadius;
  final double borderWidth;
  final Color? bgColor;
  final bool isRequired;
  final List<Widget> Function(BuildContext)? selectedItemBuilder;

  const CustomDropdown({
    super.key,
    this.value,
    this.items,
    this.hintText = 'Select',
    this.onChanged,
    this.borderRadius = 6.0,
    this.borderWidth = 1.5,
    this.label,
    this.bgColor = Colors.transparent,
    this.selectedItemBuilder,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label ?? '').textmdMedium.foregroundColor(
              AppColors.kGrey700,
            ),
        if (label != null) gapH8,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: AppColors.kGrey,
              )),
          child:

              // DropdownButtonHideUnderline(
              //   child: DropdownButton2<T>(
              //     isExpanded: true,
              //     value: value,
              //     items: items,
              //     onChanged: onChanged,
              //     hint: Text(hintText)
              //         .textxsSemibold
              //         .foregroundColor(AppColors.kHintText),
              //     dropdownStyleData:
              //         DropdownStyleData(direction: DropdownDirection.textDirection

              //             // VerticalDirection.down, // Force it to go down
              //             ),
              //   ),
              // ),

              DropdownButton<T>(
            dropdownColor: AppColors.kWhite,

            value: value,
            elevation: 0,
            padding: EdgeInsets.zero,
            style: TextStyle(
                color: AppColors.kHintText,
                fontSize: 15,
                fontFamily: GoogleFonts.manrope().fontFamily),
            hint: Text(
              hintText,
            ).textxsSemibold.foregroundColor(AppColors.kHintText),
            underline: const SizedBox.shrink(),
            icon: const Icon(Icons.keyboard_arrow_down),
            isExpanded: true, // Fixed typo here
            items: items,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
