import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/auth/widigit/auth_title.dart';
import 'package:mob_disocrd/ui/auth/widigit/authButton.dart';
import 'package:mob_disocrd/ui/auth/widigit/authLogBackgroundBox.dart';
import 'package:mob_disocrd/ui/auth/widigit/authTextInput.dart';
import 'package:mob_disocrd/ui/auth/provider/login.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginViewModel = ref.watch(loginViewModelProvider);
    loginViewModel.setContext(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: DiscordTheme.backgroundDarker,
      body: Stack(
        children: [
          AuthLogBackgroundBox(),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthTitle(title: 'Welcome back!'),
                SizedBox(height: 16.h),
                ValueListenableBuilder<String?>(
                  valueListenable: loginViewModel.emailErrorMessage,
                  builder: (context, errorText, _) => AuthTextInput(
                    labelText: "Email or Phone Number",
                    controller: loginViewModel.emailController,
                    hintText: "",
                    errorText: errorText,
                    onChanged: (_) => loginViewModel.onTyping(),
                  ),
                ),
                SizedBox(height: 16.h),
                ValueListenableBuilder<String?>(
                  valueListenable: loginViewModel.passwordErrorMessage,
                  builder: (context, errorText, _) => AuthTextInput(
                    labelText: "Password",
                    controller: loginViewModel.passwordController,
                    hintText: "",
                    isPassword: true,
                    errorText: errorText,
                    onChanged: (_) => loginViewModel.onTyping(),
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  'Use password manager?',
                  style: TextStyle(
                    color: DiscordTheme.brandLight,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 16.h),
                SizedBox(
                  width: double.infinity,
                  child: AuthButton(
                    login: loginViewModel.login,
                    isLoading: loginViewModel.isLoading,
                    text: "Login",
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {
                      // Forgot password logic here
                    },
                    child: Text('Forgot Password?'),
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
