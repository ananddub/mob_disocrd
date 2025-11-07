import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class YouFreindsWidget extends StatelessWidget {
  const YouFreindsWidget({super.key});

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
              "Friends",
              style: TextStyle(
                color: DiscordTheme.white,
                fontFamily: AppFonts.ggsans,
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
            Row(
              children: [
                SizedBox(width: 6.w),
                Icon(
                  CupertinoIcons.chevron_right,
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
