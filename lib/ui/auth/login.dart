import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class LoginScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heeight = 60.h;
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
          Expanded(
            child: Transform.rotate(
              angle: -0.5,
              origin: Offset(-100.w, -100.h),
              child: Container(
                width: 60.w,
                height: 60.h,
                decoration: BoxDecoration(color: DiscordTheme.backgroundDark),
              ),
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: Offset(140.w, heeight),
              child: CircleAvatar(
                radius: 40.r,
                backgroundColor: DiscordTheme.backgroundDark,
              ),
            ),
          ),

          Expanded(
            child: Transform.translate(
              offset: Offset(80.w, heeight + 80.h),
              child: CircleAvatar(
                radius: 60.r,
                backgroundColor: DiscordTheme.backgroundDark,
              ),
            ),
          ),

          Expanded(
            child: Transform.translate(
              offset: Offset(300.w, heeight + 150.h),
              child: CircleAvatar(
                radius: 40.r,
                backgroundColor: DiscordTheme.backgroundDark,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    'Welcom back!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20.r,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),

                Text("Email or Phone Number", textAlign: TextAlign.left),
                SizedBox(height: 5.h),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                SizedBox(height: 16.h),

                Text("Password", textAlign: TextAlign.left),

                SizedBox(height: 5.h),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(border: OutlineInputBorder()),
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
                  child: ElevatedButton(
                    onPressed: () {
                      // Login logic here
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text('Login', style: TextStyle(fontSize: 16.sp)),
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
