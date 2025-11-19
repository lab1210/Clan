import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/presentation/features/onboarding/model/onboarding_model.dart';
import 'package:my_clan/presentation/features/onboarding/widgets/onboarding_widget.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPage = 0;
  final _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            // height: MediaQuery.sizeOf(context).height * 0.9,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                PageView.builder(
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  controller: _pageController,
                  itemCount: onboardingListProvider.length,
                  itemBuilder: (_, index) {
                    final onboardingModel = onboardingListProvider[index];
                    return OnboardingWidget(onboardingModel: onboardingModel);
                  },
                ),
                Positioned(
                  bottom: 70,
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: onboardingListProvider.length,
                    effect: CustomizableEffect(
                      activeDotDecoration: DotDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                        width: 10,
                        height: 10,
                      ),
                      dotDecoration: DotDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        width: 10,
                        height: 10,
                        dotBorder: const DotBorder(
                          color: AppColors.kGray400,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
                  child: CustomAppButton(
                    onPressed: () {
                      if (currentPage == onboardingListProvider.length - 1) {
                        context.go('/registration-screen');
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    text: 'Get Started',
                    textColor: Colors.white,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
