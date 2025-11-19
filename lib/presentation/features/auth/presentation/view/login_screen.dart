import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_request.dart';
import 'package:my_clan/presentation/features/auth/presentation/notifier/login_notifier.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';
import 'package:my_clan/utils/enums.dart';
import 'package:my_clan/utils/page_loader.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final ValueNotifier<bool> _isLoginEnabled = ValueNotifier(false);

  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  final SecureStorageService _secureStorageService = SecureStorageService();
  String? userEmail;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController()..addListener(_validateInput);

    _passwordController = TextEditingController()..addListener(_validateInput);
    getUserEmail();
  }

  void _validateInput() {
    _isLoginEnabled.value =
        _emailController.text.isNotEmpty && _passwordController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  void getUserEmail() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final email = await _secureStorageService.readUserEmail();

    setState(() {
      userEmail = email ?? '';
    });

    _emailController.text = userEmail ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(loginNotifier.select((v) => v.state.isLoading));

    return Scaffold(
      body: PageLoader(
        isLoading: isLoading,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(
                  top: 104,
                  left: 117,
                  right: 117,
                ),
                height: MediaQuery.sizeOf(context).height * 0.25,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    )),
                child: Image.asset(
                  'assets/logo/clan_logo.png',
                  scale: 5,
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                child: Column(
                  children: [
                    Text('Log in').displayxsSemibold.foregroundColor(
                          AppColors.kGrey800,
                        ),
                    gapH24,
                    CustomTextField(
                      controller: _emailController,
                      labelText: 'Email Address',
                      hintText: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    gapH20,
                    CustomTextField(
                      controller: _passwordController,
                      labelText: 'Password',
                      hintText: 'Enter password',
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          context.push('/forgot-password-screen');
                        },
                        child: Text('Forgot Password?')
                            .textmdSemibold
                            .foregroundColor(AppColors.primaryColor),
                      ),
                    ),
                    gapH12,
                    ValueListenableBuilder(
                        valueListenable: _isLoginEnabled,
                        builder: (context, r, c) {
                          return CustomAppButton(
                            isEnabled: r,
                            // isLoading: isLoading,
                            text: 'Login',
                            onPressed: () {
                              _login();
                            },
                            textColor: AppColors.kWhite,
                          );
                        }),
                    gapH24,
                    SvgPicture.asset('assets/icons/biometric.svg'),
                    gapH8,
                    Text('Use biometric login')
                        .textmdMedium
                        .foregroundColor(AppColors.kGrey700),
                    gapH104,
                    RichText(
                        text: TextSpan(
                      text: 'Don\'t have an account? ',
                      style: TextStyle(
                          color: AppColors.kGrey50,
                          fontSize: 12,
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w300,
                          height: 1),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.push('/registration-screen');
                            },
                          text: 'Sign Up',
                          style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 13,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w300,
                              height: 1),
                        )
                      ],
                    ))
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _login() async {
    final data = LoginRequest(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    await _secureStorageService.writeUserEmail(
        email: _emailController.text.trim());

    ref.read(loginNotifier.notifier).login(
        data: data,
        onError: (error) {
          context.showError(message: error);
        },
        onSuccess: (message) {
          context.showSuccess(message: message);
          context.go('/dashboard');
        });
  }
}
