import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class CustomSearchFieldWidget extends StatelessWidget {
  const CustomSearchFieldWidget(
      {super.key,
      required this.controller,
      this.onChanged,
      this.hintText,
      this.labelText});
  final TextEditingController controller;
  final String? hintText;
  final String? labelText;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText?.isNotEmpty ?? labelText != null)
          Column(
            children: [
              Text(labelText ?? '').textsmBold.foregroundColor(
                    AppColors.black,
                  ),
              gapH8,
            ],
          ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.dividerColor),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: onChanged,
                  controller: controller,
                  style: TextStyle(
                    fontFamily: GoogleFonts.manrope().fontFamily,
                  ),
                  decoration: InputDecoration(
                    hintText: hintText ?? 'Search',
                    hintStyle: TextStyle(
                      fontFamily: GoogleFonts.manrope().fontFamily,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              gapW8,
              SvgPicture.asset('assets/icons/search.svg'),
            ],
          ),
        ),
      ],
    );
  }
}
