import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class CustomIconButton extends StatelessWidget {
  final String text;
  final String icon;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color textColor;
  final VoidCallback onPressed;
  final FocusNode? focusNode;
  final bool? isLoading;
  final bool? hasBorder;

  final bool isEnabled;

  const CustomIconButton({
    super.key,
    required this.text,
    required this.icon,
    this.backgroundColor,
    this.borderColor,
    this.isEnabled = true,
    this.textColor = Colors.black,
    required this.onPressed,
    this.focusNode,
    this.isLoading,
    this.hasBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        focusNode: focusNode,
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primaryColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          minimumSize: const Size(double.infinity, 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: hasBorder == true
                ? BorderSide(
                    color: borderColor ?? AppColors.kBlack,
                    width: 1,
                  )
                : BorderSide.none,
          ),
        ),
        child: (isLoading ?? false)
            ? const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(icon),
                  gapW8,
                  Text(
                    text,
                  ).textmdBold.foregroundColor(textColor),
                ],
              ),
      ),
    );
  }
}
