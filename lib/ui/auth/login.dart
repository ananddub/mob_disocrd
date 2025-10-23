
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/repo/service.dart';
import 'package:mob_disocrd/data/socket/socket.dart';
import 'package:rxdart/rxdart.dart';
import 'dart:math';


class LoginScreen extends ConsumerWidget {
  BehaviorSubject<bool> hidePassword = BehaviorSubject.seeded(true);
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  BehaviorSubject<bool> isLoading = BehaviorSubject.seeded(false);
  LoginScreen({super.key});

  void dispose() {
    hidePassword.close();
    isLoading.close();
  }

  void login(BuildContext context) async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    isLoading.add(true);
    final random = Random();
    final id =  random.nextInt(10) + 1;
    await Services.user.createUser(
      username: "cba${androidInfo.manufacturer.length.toString()}",
      email: emailController.text,
      fullName: "test user",
      profilePic: null,
      isMain: true,
      backgroundPic: null,
      status: "online",
      bio: "test bio",
      colorCode: "#FF0000",
      backgroundColor: "#FFFF00",
      id: androidInfo.manufacturer.length,
    );

    await Phoenix.ensureInitialized();
    // ignore: use_build_context_synchronously
    context.go(AppRoute.tabbar);
    isLoading.add(false);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) { final heeight = 60.h;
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
                  controller: emailController,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                SizedBox(height: 16.h),

                Text("Password", textAlign: TextAlign.left),

                SizedBox(height: 5.h),
                TextField(
                  obscureText: true,
                  controller: passwordController,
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
                    onPressed: () => login(context),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: StreamBuilder(
                      stream: isLoading,
                      builder: (context, snapshot) {
                        if (snapshot.hasData && snapshot.data == true) {
                          return CircularProgressIndicator();
                        }
                        return Text('Login', style: TextStyle(fontSize: 16.sp));
                      },
                    ),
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
