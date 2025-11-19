import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class BottomNavWidget extends ConsumerWidget {
  const BottomNavWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = [
      'Clan',
      'Purse',
      'Updates',
      'Profile',
    ];

    final v = ref.watch(currentIndexProvider);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 13,
      ),
      decoration: const BoxDecoration(
        color: AppColors.kWhite,
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            return Expanded(
              child: InkWell(
                onTap: () {
                  ref.read(currentIndexProvider.notifier).state = index;
                },
                // onTap: () {
                //   ref.read(currentIndexProvider.notifier).state = index;
                // },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                        'assets/icons/${index == v ? '${items[index].toLowerCase()}-filled' : items[index].toLowerCase()}.svg'),
                    gapH4,
                    Text(items[index]).textxsRegular.foregroundColor(index == v
                        ? AppColors.primaryColor
                        : AppColors.bottomNavUnselected)
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

final currentIndexProvider = StateProvider<int>((ref) => 0);
