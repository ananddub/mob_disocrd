import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class YouMemberSinceWidget extends StatelessWidget {
  const YouMemberSinceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: DiscordTheme.backgroundDarker,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5.h,
          children: [
            Text(
              "Member Since",
              style: TextStyle(
                color: DiscordTheme.gray300,
                fontFamily: AppFonts.ggsans,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              spacing: 10.w,
              children: [
                SizedBox(
                  height: 18.h,
                  width: 18.w,
                  child: Image.asset(AppIcons.img_log_dark),
                ),
                Text(
                  "August 28, 2023",
                  style: TextStyle(
                    color: DiscordTheme.gray300,
                    fontFamily: AppFonts.ggsans,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
