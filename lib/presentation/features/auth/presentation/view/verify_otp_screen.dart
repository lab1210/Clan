import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_pin_field.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class VerifyOtpScreen extends ConsumerStatefulWidget {
  const VerifyOtpScreen({
    super.key,
    required this.email,
    required this.isResetPassword,
  });
  final String email;
  final bool isResetPassword;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends ConsumerState<VerifyOtpScreen> {
  final ValueNotifier<bool> _isVerifypEnabled = ValueNotifier(false);
  late TextEditingController _otpController;

  @override
  void initState() {
    super.initState();

    _otpController = TextEditingController()..addListener(_validateInput);
  }

  void _validateInput() {
    _isVerifypEnabled.value = _otpController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final isLoading =
    //     ref.watch(verifyOtpNotifier.select((v) => v.state.isLoading));
    return Scaffold(
      appBar: CustomAppBar(title: 'Verify your account'),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 60),
          child: Center(
            child: Column(
              children: [
                gapH32,
                SvgPicture.asset('assets/icons/keys.svg'),
                gapH24,
                Text(
                  'Please confirm your account by\n entering the code sent to',
                )
                    .textxsRegular
                    .alignText(
                      TextAlign.center,
                    )
                    .foregroundColor(AppColors.kGray400),
                gapH8,
                Text(
                  widget.email,
                )
                    .textsmMedium
                    .alignText(
                      TextAlign.center,
                    )
                    .foregroundColor(AppColors.kGray700),
                gapH24,
                CustomTextPinField(
                  controller: _otpController,
                ),
                gapH20,
                Text(
                  'Didn\'t receive any code?',
                )
                    .textxsMedium
                    .alignText(
                      TextAlign.center,
                    )
                    .foregroundColor(AppColors.kGray700),
                gapH12,
                Text(
                  'Resend new code',
                )
                    .textsmMedium
                    .alignText(
                      TextAlign.center,
                    )
                    .foregroundColor(AppColors.primaryColor),
                gapH104,
                ValueListenableBuilder(
                    valueListenable: _isVerifypEnabled,
                    builder: (context, r, c) {
                      return CustomAppButton(
                        isEnabled: r,
                        text: 'Verify',
                        //    isLoading: isLoading,
                        onPressed: () {
                          if (_otpController.text.length < 4) {
                            context.showError(
                                title: 'Error',
                                message: 'Otp must be 4 characters long');
                          } else {
                            _verifyOtp();
                          }
                        },
                        textColor: AppColors.kWhite,
                      );
                    }),
              ],
            ),
          ),
        ),
      )),
    );
  }

  void _verifyOtp() {
    // final data =
    //     VerifyOtpRequest(email: widget.email, otp: _otpController.text.trim());

    // ref.read(verifyOtpNotifier.notifier).verifyOtp(
    //     data: data,
    //     onError: (error) {
    //       context.showError(message: error);
    //     },
    //     onSuccess: (message) {
    //       context.showSuccess(message: message);
    //       widget.isResetPassword == true
    //           ? Navigator.push(
    //               context,
    //               MaterialPageRoute(
    //                 builder: (_) => ChangePasswordScreen(
    //                   email: widget.email,
    //                   otp: _otpController.text.trim(),
    //                 ),
    //               ),
    //             )
    //           : context.push('/set-pin-screen');
    //     });
  }
}
