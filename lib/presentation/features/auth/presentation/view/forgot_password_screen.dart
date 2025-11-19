import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends ConsumerState<ForgotPasswordScreen> {
  final ValueNotifier<bool> _isEnabled = ValueNotifier(false);
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();

    _emailController = TextEditingController()..addListener(_validateInput);
  }

  void _validateInput() {
    _isEnabled.value = _emailController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    // final isLoading =
    //     ref.watch(forgotPasswordNotifier.select((v) => v.state.isLoading));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.kGrey400,
          ),
          onPressed: () {
            context.pop();
          },
        ),
        title: Text(
          'Reset Password',
        ).displayxsSemibold.foregroundColor(
              AppColors.kGrey800,
            ),
        centerTitle: true,
        backgroundColor: AppColors.kWhite,
        elevation: 0,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 60),
          child: Column(
            children: [
              gapH24,
              SvgPicture.asset('assets/icons/reset_password.svg'),
              gapH24,
              Text(
                'Please enter your email below to\n reset your password',
              ).textmdMedium.alignText(TextAlign.center).foregroundColor(
                    AppColors.kGray700,
                  ),
              gapH48,
              CustomTextField(
                controller: _emailController,
                labelText: 'Email Address',
                hintText: 'Enter your email',
              ),
              gapH104,
              gapH48,
              ValueListenableBuilder(
                  valueListenable: _isEnabled,
                  builder: (context, r, c) {
                    return CustomAppButton(
                      // isLoading: isLoading,
                      isEnabled: r,
                      text: 'Submit',
                      onPressed: () {
                        _forgotPassword();
                      },
                      textColor: AppColors.kWhite,
                    );
                  }),
            ],
          ),
        ),
      )),
    );
  }

  void _forgotPassword() {
    // final data = ForgotPasswordRequest(email: _emailController.text.trim());

    // ref.read(forgotPasswordNotifier.notifier).forgotPassword(
    //       data: data,
    //       onError: (error) {
    //         context.showError(message: error);
    //       },
    //       onSuccess: (message) {
    //         context.showSuccess(message: message);
    //         Navigator.push(
    //           context,
    //           MaterialPageRoute(
    //             builder: (_) => VerifyOtpScreen(
    //               email: _emailController.text.trim(),
    //               isResetPassword: true,
    //             ),
    //           ),
    //         );
    //       },
    //     );
  }
}
