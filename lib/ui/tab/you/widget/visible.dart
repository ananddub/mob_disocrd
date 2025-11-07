import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class YouVisibleWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
        decoration: BoxDecoration(
          color: DiscordTheme.backgroundDarker,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Note (only visible to you)",
              style: TextStyle(
                color: DiscordTheme.white,
                fontFamily: AppFonts.ggsans,
                fontSize: 16.sp,
              ),
            ),
            Row(
              children: [
                SizedBox(width: 6.w),
                Icon(
                  Amicons.flaticon_file_rounded_fill,
                  color: DiscordTheme.white,
                  size: 16.sp,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
