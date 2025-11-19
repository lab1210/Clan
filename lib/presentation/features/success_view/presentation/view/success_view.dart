import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/theme.dart';

class SuccessView extends StatelessWidget {
  const SuccessView(
      {super.key, required this.message, required this.description});
  final String message;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                  height: 141,
                  width: 105,
                  child: Image.asset('assets/images/success_icon.png')),
              gapH8,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: Column(
                  children: [
                    Text(message)
                        .textxlBold
                        .foregroundColor(
                          AppColors.primaryColor,
                        )
                        .font(weight: FontWeight.w900),
                    gapH12,
                    Text(
                      description,
                      textAlign: TextAlign.center,
                    ).textmdMedium.foregroundColor(AppColors.kGrey800),
                  ],
                ),
              ),
              gapH104,
              gapH48,
              CustomAppButton(
                text: 'OK',
                onPressed: () {
                  context.goNamed(AppRoutes.dashboard.name);
                },
                textColor: AppColors.kWhite,
              )
            ],
          ),
        ),
      )),
    );
  }
}
