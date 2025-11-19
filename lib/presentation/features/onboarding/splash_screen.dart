import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/theme/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _navigateToOnboardingScreen();
    super.initState();
  }

  void _navigateToOnboardingScreen() async {
    final token = await SecureStorageService().readAccessToken();
    Future.delayed(const Duration(seconds: 3), () {
      if (token == null) {
        if (mounted) {
          context.go('/onboarding-screen');
        }
      } else {
        if (mounted) {
          context.go('/login-screen');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
        ),
        child: Image.asset(
          'assets/logo/clan_logo.png',
          scale: 4,
        ),
      ),
    );
  }
}
