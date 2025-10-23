import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/app_route.dart';

class WelocomeScreen extends ConsumerWidget {
  const WelocomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void navigateToRegister() {
      context.push(AppRoute.register);
    }

    void navigateToLogin() {
      context.push(AppRoute.login);
    }

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(AppIcons.welcomeBg),
          Column(
            children: [
              Expanded(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppIcons.logoForeground, width: 200.w),

                        Transform.translate(
                          offset: Offset(0, -45.h),
                          child: Column(
                            children: [
                              Text(
                                "Welcome To Discord",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 34.sp,
                                  fontFamily: AppFonts.abcGintoNord,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                "Hang out, play games, or just talk. Tap below to get started!",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontFamily: AppFonts.ggsans,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 20.h, left: 20.w, right: 20.w),
                child: Column(
                  spacing: 8.h,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: navigateToRegister,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                        ),
                        child: Text(
                          'Register',
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: AppFonts.ggsans,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: navigateToLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromRGBO(22, 27, 188, 1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                        ),
                        child: Text(
                          'Login in',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: AppFonts.ggsans,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
