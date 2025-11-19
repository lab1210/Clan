import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_response.dart';
import 'package:my_clan/presentation/features/profile/presentation/widgets/profile_details_widget.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/theme/theme.dart';

class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView> {
  LoginResponse? profile;

  @override
  void initState() {
    getUserData();
    super.initState();
  }

  getUserData() async {
    profile = await SecureStorageService().getStoredProfile();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.kGray100,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Profile')
            .textxlSemibold
            .foregroundColor(AppColors.kGrey800),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Stack(
              children: [
                Column(
                  children: [
                    gapH64,
                    Container(
                      padding: const EdgeInsets.only(
                          top: 20, bottom: 8, left: 20, right: 20),
                      decoration: BoxDecoration(
                        color: AppColors.kWhite,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          ProfileDetailsWidget(
                            title: 'Full Name',
                            subTitle: profile?.fullName ?? 'N/A',
                            icon: 'assets/icons/user.svg',
                          ),
                          gapH12,
                          ProfileDetailsWidget(
                            title: 'Email',
                            subTitle: profile?.email ?? 'N/A',
                            icon: 'assets/icons/email.svg',
                          ),
                          gapH12,
                          ProfileDetailsWidget(
                            title: 'Phone Number',
                            subTitle: profile?.phone ?? 'N/A',
                            icon: 'assets/icons/phone.svg',
                            hasDivider: false,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height * 0.32,
                    ),
                    Row(
                      children: [
                        Transform.scale(
                            scaleY: 1,
                            scaleX: 1,
                            child: Switch(
                                activeTrackColor: AppColors.primaryColor,
                                // inactiveTrackColor: colorScheme.cardColor,
                                value: false,
                                onChanged: (newValue) {})),
                        Text('Fingerprint Login')
                            .textmdMedium
                            .foregroundColor(AppColors.kGrey800),
                      ],
                    ),
                    gapH12,
                    CustomAppButton(
                      text: 'Edit Profile',
                      onPressed: () {},
                      textColor: AppColors.kWhite,
                    )
                  ],
                ),
                Positioned(
                  top: 0,
                  left: 140,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage:
                            AssetImage('assets/images/user_profile.png'),
                      ),
                      SizedBox(
                        width: 90,
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.kLightPurple,
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset('assets/icons/settings.svg'),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
