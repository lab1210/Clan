import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class InviteBottomNavItemsWidget extends StatelessWidget {
  const InviteBottomNavItemsWidget(
      {super.key, required this.icon, required this.text, this.onTap});
  final String icon;
  final String text;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          SvgPicture.asset(icon),
          Text(text).textxsMedium.foregroundColor(AppColors.kGray400)
        ],
      ),
    );
  }
}
