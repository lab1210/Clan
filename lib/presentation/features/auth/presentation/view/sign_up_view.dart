import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/presentation/features/auth/data/model/registration_request.dart';
import 'package:my_clan/presentation/features/auth/presentation/notifier/register_notifier.dart';
import 'package:my_clan/presentation/features/auth/presentation/view/verify_otp_screen.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';
import 'package:my_clan/utils/enums.dart';
import 'package:my_clan/utils/page_loader.dart';

class RegistrationScreen extends ConsumerStatefulWidget {
  const RegistrationScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignUpViewState();
}

class _SignUpViewState extends ConsumerState<RegistrationScreen> {
  final ValueNotifier<bool> _isSignUpEnabled = ValueNotifier(false);
  late TextEditingController _fullNameController;
  late TextEditingController _referralCodeController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _phoneNumberController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController()..addListener(_validateInput);
    _referralCodeController = TextEditingController()
      ..addListener(_validateInput);
    _passwordController = TextEditingController()..addListener(_validateInput);
    _phoneNumberController = TextEditingController()
      ..addListener(_validateInput);

    _fullNameController = TextEditingController()..addListener(_validateInput);
  }

  void _validateInput() {
    _isSignUpEnabled.value = _emailController.text.isNotEmpty &&
        _fullNameController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _phoneNumberController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneNumberController.dispose();

    _fullNameController.dispose();
    _referralCodeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading =
        ref.watch(registerNotifier.select((v) => v.state.isLoading));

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
              SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                  child: Column(
                    children: [
                      Text('Sign up').displayxsSemibold.foregroundColor(
                            AppColors.kGrey800,
                          ),
                      gapH24,
                      CustomTextField(
                        controller: _fullNameController,
                        labelText: 'Full Name',
                        hintText: 'Enter full name',
                      ),
                      gapH20,
                      CustomTextField(
                        controller: _emailController,
                        labelText: 'Email Address',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      gapH20,
                      CustomTextField(
                        controller: _phoneNumberController,
                        labelText: 'Phone Number',
                        hintText: 'Enter phone number',
                        keyboardType: TextInputType.phone,
                        maxLength: 11,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                      gapH20,
                      CustomTextField(
                        controller: _passwordController,
                        labelText: 'Password',
                        hintText: 'Enter password',
                      ),
                      gapH20,
                      CustomTextField(
                        controller: _referralCodeController,
                        labelText: 'Referral Code (Optional)',
                        hintText: 'Enter referral code ',
                      ),
                      gapH40,
                      ValueListenableBuilder(
                          valueListenable: _isSignUpEnabled,
                          builder: (context, r, c) {
                            return CustomAppButton(
                              isEnabled: r,
                              //   isLoading: isLoading,
                              text: 'Sign up',
                              onPressed: () {
                                if (_passwordController.text.length < 6) {
                                  context.showError(
                                      title: 'Error',
                                      message:
                                          'Password must be at least 6 characters long');
                                } else {
                                  // _register();
                                  _register();
                                }
                              },
                              textColor: AppColors.kWhite,
                            );
                          }),
                      gapH32,
                      RichText(
                          text: TextSpan(
                        text: 'Already have an account? ',
                        style: TextStyle(
                            color: AppColors.kGrey50,
                            fontSize: 13,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w300,
                            height: 1),
                        children: [
                          TextSpan(
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                context.push('/login-screen');
                              },
                            text: 'Login',
                            style: TextStyle(
                                color: AppColors.primaryColor,
                                fontSize: 12,
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w300,
                                height: 1),
                          )
                        ],
                      ))
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _register() {
    final data = RegisterRequest(
        fullname: _fullNameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneNumberController.text.trim(),
        password: _passwordController.text.trim(),
        promo: _referralCodeController.text.trim());

    ref.read(registerNotifier.notifier).register(
        data: data,
        onError: (error) {
          context.showError(message: error);
        },
        onSuccess: (message) {
          context.showSuccess(message: message);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VerifyOtpScreen(
                email: _emailController.text.trim(),
                isResetPassword: false,
              ),
            ),
          );
        });
  }
}
