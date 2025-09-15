import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';

class YouScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final height = kToolbarHeight;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: kToolbarHeight + 80.h,
            width: double.infinity,
            color: DiscordTheme.yellow,
            child: Stack(
              children: [
                buildTopBar(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Transform.translate(
                      offset: Offset(0, 50.h),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: DiscordTheme.backgroundDarker,
                          shape: BoxShape.circle,
                        ),
                        child: UserImage(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 40.h),
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Das",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "anand7070",
                  style: TextStyle(color: Colors.white70, fontSize: 14.sp),
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 6.w,
                          children: [
                            Icon(
                              CupertinoIcons.pencil,
                              color: Colors.white,
                              size: 20.sp,
                            ),
                            Text(
                              "Edit Profile",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTopBar() {
    final style = IconButton.styleFrom(
      backgroundColor: DiscordTheme.backgroundDark.withOpacity(0.8),
      iconSize: 16.sp,
      fixedSize: Size(5.w, 5.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)),
      shadowColor: Colors.transparent,
    );
    return Column(
      children: [
        SizedBox(height: kToolbarHeight),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton.filled(
              color: DiscordTheme.backgroundDark,
              icon: Icon(Icons.settings, color: Colors.white),
              style: style,
              onPressed: () {},
            ),
            SizedBox(width: 10.w),
            IconButton.filled(
              style: style,
              icon: Icon(Icons.edit, color: Colors.white),
              onPressed: () {},
            ),
            SizedBox(width: 10.w),
            IconButton.filled(
              style: style,
              focusColor: DiscordTheme.backgroundDark,
              icon: Icon(Icons.add, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}
