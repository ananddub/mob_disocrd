import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class FriendRequestWidget extends StatelessWidget {
  const FriendRequestWidget({super.key});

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
            Row(
              children: [
                Icon(
                  Amicons.iconly_send_fill,
                  color: DiscordTheme.white,
                  size: 20.sp,
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Friend Requests",
                      style: TextStyle(
                        color: DiscordTheme.white,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "0 received - 1 sent",
                      style: TextStyle(
                        color: DiscordTheme.white,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Icon(
              CupertinoIcons.chevron_right,
              color: DiscordTheme.white,
              size: 16.sp,
            ),
          ],
        ),
      ),
    );
  }
}
