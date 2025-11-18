import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/auth/widigit/auth_title.dart';
import 'package:mob_disocrd/ui/auth/widigit/authAppBar.dart';
import 'package:mob_disocrd/ui/auth/widigit/auth_reg_background_box.dart';
import 'package:mob_disocrd/ui/auth/widigit/authButton.dart';
import 'package:mob_disocrd/ui/auth/widigit/authTextInput.dart';
import 'package:mob_disocrd/ui/auth/provider/register.dart';

class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(registerViewModelProvider);
    viewModel.setContext(context);

    return Scaffold(
      appBar: AuthAppBar(),
      backgroundColor: DiscordTheme.backgroundDarker,
      body: Stack(
        children: [
          AuthRegBackgroundBox(),
          Padding(
            padding: EdgeInsets.all(14.0.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthTitle(title: 'Welcome! Create your account'),
                SizedBox(height: 16.h),
                ValueListenableBuilder<String?>(
                  valueListenable: viewModel.emailErrorMessage,
                  builder: (context, errorText, child) => AuthTextInput(
                    labelText: "Email or Phone Number",
                    controller: viewModel.emailController,
                    hintText: "",
                    keyboardType: TextInputType.emailAddress,
                    errorText: errorText,
                    onChanged: (_) => viewModel.onTyping(),
                  ),
                ),
                SizedBox(height: 16.h),
                ValueListenableBuilder<String?>(
                  valueListenable: viewModel.passwordErrorMessage,
                  builder: (context, errorText, child) => AuthTextInput(
                    labelText: "Password",
                    controller: viewModel.passwordController,
                    hintText: "",
                    isPassword: true,
                    errorText: errorText,
                    onChanged: (_) => viewModel.onTyping(),
                  ),
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  width: double.infinity,
                  child: AuthButton(
                    login: viewModel.register,
                    isLoading: viewModel.isLoading,
                    text: "Register",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
