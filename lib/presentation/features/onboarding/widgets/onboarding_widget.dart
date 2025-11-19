import 'package:flutter/material.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/onboarding/model/onboarding_model.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({super.key, required this.onboardingModel});
  final OnboardingModel onboardingModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          flex: 4,
          // height: MediaQuery.of(context).size.height * 0.8,
          // width: MediaQuery.of(context).size.width,
          // decoration: BoxDecoration(
          //     borderRadius: BorderRadius.only(
          //   bottomLeft: Radius.circular(32),
          //   bottomRight: Radius.circular(32),
          // )),
          child: SizedBox(
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              child: Image.asset(
                onboardingModel.image,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        gapH32,
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              children: [
                Text(
                  onboardingModel.title,
                ).displayxxxsBold.alignText(TextAlign.center).foregroundColor(
                      AppColors.primaryColor,
                    ),
                gapH8,
                Text(
                  onboardingModel.description,
                ).textsmRegular.alignText(TextAlign.center).foregroundColor(
                      AppColors.primaryColor,
                    ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
