import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar(
      {super.key, required this.title, this.leading, this.backgroundColor});
  final String title;
  final Widget? leading;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading ??
          IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.kGrey400,
            ),
            onPressed: () {
              context.pop();
            },
          ),
      title: Text(
        title,
      ).textxlSemibold.foregroundColor(
            AppColors.kGrey800,
          ),
      centerTitle: true,
      backgroundColor: backgroundColor ?? AppColors.kWhite,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
