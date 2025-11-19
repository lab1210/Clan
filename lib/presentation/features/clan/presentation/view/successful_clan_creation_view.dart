import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/theme.dart';

class SuccessfulClanCreationView extends StatelessWidget {
  const SuccessfulClanCreationView(
      {super.key, required this.clanId, required this.clanName});
  final String clanId;
  final String clanName;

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
                    Text('Clan Created Successfully')
                        .textxlBold
                        .foregroundColor(
                          AppColors.primaryColor,
                        )
                        .font(weight: FontWeight.w900),
                    gapH12,
                    Text(
                      '$clanName\'s Clan Successful. You can now start add members',
                      textAlign: TextAlign.center,
                    ).textmdMedium.foregroundColor(AppColors.kGrey800),
                    gapH48,
                    Text('Your Clan ID: $clanId').textmdBold.foregroundColor(
                          AppColors.kGrey800,
                        ),
                  ],
                ),
              ),
              gapH104,
              gapH48,
              CustomAppButton(
                text: 'Invite Friends',
                onPressed: () {
                  context.pushNamed(AppRoutes.inviteFriends.name, extra: {
                    'clanId': clanId,
                  });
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
