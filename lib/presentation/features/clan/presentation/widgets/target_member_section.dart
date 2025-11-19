import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class TargetMembersSection extends StatelessWidget {
  const TargetMembersSection({
    super.key,
    required this.progressPercentage,
    required this.thriftAmount,
    required this.thriftMembers,
  });

  final double progressPercentage;
  final String thriftAmount;
  final String thriftMembers;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 22, top: 20, bottom: 16, right: 22),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.kDeepBlueMain,
            Color(0xFF085FBC),
            Color(0xFF0880ED)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset('assets/icons/target.svg'),
                    gapW4,
                    Text('Target')
                        .textxsMedium
                        .foregroundColor(AppColors.kWhite)
                  ],
                ),
                gapH4,
                Row(
                  children: [
                    Text(
                      '₦',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    Text(thriftAmount)
                        .textxlBold
                        .foregroundColor(AppColors.kWhite),
                  ],
                )
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset('assets/icons/members.svg'),
                    gapW4,
                    Text('Members')
                        .textxsMedium
                        .foregroundColor(AppColors.kWhite)
                  ],
                ),
                gapH4,
                Text(thriftMembers).textxlBold.foregroundColor(AppColors.kWhite)
              ],
            )
          ],
        ),
        gapH40,
        gapH20,
        // Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     Text('Progress').textxsSemibold.foregroundColor(AppColors.kWhite),
        //     gapH16,
        //     LayoutBuilder(
        //       builder: (context, constraints) {
        //         return Stack(
        //           clipBehavior: Clip.none,
        //           children: [
        //             // Progress bar container
        //             SizedBox(
        //               width: double.infinity,
        //               child: Stack(
        //                 children: [
        //                   // Background bar
        //                   Container(
        //                     height: 3,
        //                     decoration: BoxDecoration(
        //                       color: Colors.white,
        //                       borderRadius: BorderRadius.circular(3),
        //                     ),
        //                   ),
        //                   // Progress bar
        //                   FractionallySizedBox(
        //                     widthFactor: progressPercentage / 100,
        //                     child: Container(
        //                       height: 3,
        //                       decoration: BoxDecoration(
        //                         color: AppColors.kLightBlueMain,
        //                         borderRadius: BorderRadius.circular(3),
        //                       ),
        //                     ),
        //                   ),
        //                 ],
        //               ),
        //             ),
        //             // Percentage text positioned above the progress indicator
        //             Positioned(
        //               left:
        //                   (constraints.maxWidth * (progressPercentage / 100)) -
        //                       15,
        //               top: -20,
        //               child: Text(
        //                 '${progressPercentage.toInt()}%',
        //               ).textxsBold.foregroundColor(
        //                     AppColors.kPercentageColor,
        //                   ),
        //             ),
        //           ],
        //         );
        //       },
        //     ),
        //   ],
        // )
      ]),
    );
  }
}
