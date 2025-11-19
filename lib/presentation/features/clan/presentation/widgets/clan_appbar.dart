import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ClanAppbar extends StatelessWidget implements PreferredSizeWidget {
  const ClanAppbar({super.key, required this.userName});
  final String userName;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          Container(
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: ClipRRect(
              child: Image.asset(
                'assets/images/user_profile.png',
                fit: BoxFit.cover,
                scale: 10,
              ),
            ),
          ),
          gapW8,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello $userName!👋",
              ).textmdBold.foregroundColor(AppColors.kGrey800),
              gapH4,
              Text('Welcome Back').textxxsSemibold
            ],
          ),
        ],
      ),
      actions: [
        GestureDetector(
          onTap: () {
            context.pushNamed(AppRoutes.notification.name);
          },
          child: Container(
            margin: EdgeInsets.only(right: 16),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryColor.withValues(alpha: 0.1),
            ),
            child: SvgPicture.asset(
              'assets/icons/notification.svg',
            ),
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
