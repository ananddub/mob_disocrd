import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:mob_disocrd/ui/tab/you/widget/backgrounPic.dart';
import 'package:mob_disocrd/ui/tab/you/widget/bottomsheet.dart';
import 'package:mob_disocrd/ui/tab/you/widget/customstatus.dart';
import 'package:mob_disocrd/ui/tab/you/widget/freinds.dart';
import 'package:mob_disocrd/ui/tab/you/widget/mebersicnec.dart';
import 'package:mob_disocrd/ui/tab/you/widget/topButtonBar.dart';
import 'package:mob_disocrd/ui/tab/you/widget/user.dart';
import 'package:mob_disocrd/ui/tab/you/widget/visible.dart';

class YouScreen extends ConsumerWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: DiscordTheme.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          YouBackgroundPicWidget(
            height: kToolbarHeight + 80.h,
            width: double.infinity,
            color: DiscordTheme.yellow,
            child: Stack(
              children: [
                YouTopButtonBar(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Transform.translate(
                      offset: Offset(0, 50.h),
                      child: Padding(
                        padding: EdgeInsets.only(left: 5.w),
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,

                              builder: (context) =>
                                  YouBottomSheetOnlineStatus(),
                            );
                          },
                          child: YouUserProfilePicWidget(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          YouCustomStatusWidget(),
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
                Container(
                  padding: EdgeInsets.only(right: 15.w),
                  child: Row(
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
                                Amicons.flaticon_pencil_rounded_fill,
                                color: Colors.white,
                                size: 15.sp,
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
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          YouMemberSinceWidget(),
          SizedBox(height: 10.h),
          GestureDetector(
            onTap: () => context.push(AppRoute.friends),
            child: YouFreindsWidget(),
          ),
          SizedBox(height: 10.h),
          YouVisibleWidget(),
        ],
      ),
    );
  }
}
