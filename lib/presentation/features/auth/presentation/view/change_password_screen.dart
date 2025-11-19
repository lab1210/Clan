import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({
    super.key,
    required this.email,
    required this.otp,
  });
  final String email;
  final String otp;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final ValueNotifier<bool> _isEnabled = ValueNotifier(false);
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController()..addListener(_validateInput);
    _confirmPasswordController = TextEditingController()
      ..addListener(_validateInput);
  }

  void _validateInput() {
    _isEnabled.value = _passwordController.text.isNotEmpty &&
        _passwordController.text == _confirmPasswordController.text;
  }

  @override
  Widget build(BuildContext context) {
    // final isLoading =
    //     ref.watch(resetPasswordNotifier.select((v) => v.state.isLoading));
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
          'New Password',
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
              gapH32,
              Text(
                'Enter New Password',
                // style: Theme.of(context).textTheme.headlineLarge,
              ).displayxxxsBold,
              gapH24,
              CustomTextField(
                controller: _passwordController,
                labelText: 'New Password',
                hintText: 'Enter your new password',
              ),
              gapH24,
              CustomTextField(
                controller: _confirmPasswordController,
                labelText: 'Confirm New Password',
                hintText: 'Re-Enter your password',
              ),
              gapH48,
              ValueListenableBuilder(
                  valueListenable: _isEnabled,
                  builder: (context, r, c) {
                    return CustomAppButton(
                      isEnabled: r,
                      text: 'Reset Password',
                      onPressed: () {
                        _resetPassword();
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

  void _resetPassword() {
    // final data = ResetPasswordRequest(
    //     email: widget.email,
    //     otp: widget.otp,
    //     password: _passwordController.text);

    // ref.read(resetPasswordNotifier.notifier).resetPassword(
    //       data: data,
    //       onError: (error) {
    //         context.showError(message: error);
    //       },
    //       onSuccess: (message) {
    //         context.showSuccess(message: message);
    //         context.go('/login-screen');
    //       },
    //     );
  }
}
