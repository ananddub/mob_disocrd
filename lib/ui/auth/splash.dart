import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/app_route.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});
  void checkUser(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      if (context.mounted) go_login(context);
    });
  }

  void go_login(BuildContext context) {
    context.push(AppRoute.welcome);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    checkUser(context);
    return Scaffold(
      body: Center(
        child: Center(
          child: Image.asset(
            AppIcons.logoForeground,
            height: 160.h,
            width: 160.w,
          ),
        ),
      ),
    );
  }
}
