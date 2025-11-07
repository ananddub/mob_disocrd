import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/repo/tables.dart';

class MessagesActions extends StatelessWidget {
  const MessagesActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            context.push(AppRoute.searchFreind);
          },
          iconSize: 20.h,
          style: IconButton.styleFrom(
            backgroundColor: DiscordTheme.backgroundDark,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
            shadowColor: Colors.transparent,
          ),
          color: Colors.white70,
          icon: Icon(Icons.search, color: Colors.white70, size: 16.h),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: ElevatedButton(
            onPressed: () => context.push(AppRoute.addFriends),
            style: ElevatedButton.styleFrom(
              backgroundColor: DiscordTheme.backgroundDark,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100.r),
              ),
              padding: EdgeInsets.symmetric(vertical: 0.h),
              shadowColor: Colors.transparent,
            ),

            child: Row(
              spacing: 10.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_add, color: Colors.white70, size: 16.sp),
                Text(
                  'Add freinds',
                  style: TextStyle(
                    color: Colors.white70,
                    fontFamily: AppFonts.ggsans,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
