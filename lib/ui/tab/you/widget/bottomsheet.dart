import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/widget/getStatus.dart';

class YouBottomSheetOnlineStatus extends StatelessWidget {
  const YouBottomSheetOnlineStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: DiscordTheme.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Divider(
              color: DiscordTheme.backgroundDarker,
              thickness: 4.h,
              radius: BorderRadius.circular(100.r),
              indent: 140.w,
              endIndent: 140.w,
            ),
          ),
          Center(
            child: Text(
              'Change Online Status',
              style: TextStyle(
                color: DiscordTheme.white,
                fontSize: 16.sp,
                fontFamily: AppFonts.ggsans,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            "Online Status",
            style: TextStyle(
              color: DiscordTheme.gray300,
              fontSize: 14.sp,
              fontFamily: AppFonts.ggsans,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 10.h),
          Container(
            decoration: BoxDecoration(
              color: DiscordTheme.backgroundDarker,
              borderRadius: BorderRadius.circular(10.r),
            ),
            padding: EdgeInsets.only(left: 10.w, top: 15.h, bottom: 15.h),
            child: Column(
              children: [
                buildStatusOption("Online", DiscordTheme.green, true),
                dividerLine(),
                buildStatusOption("Idle", DiscordTheme.yellow, false),
                dividerLine(),
                buildStatusOption("Do Not Disturb", DiscordTheme.red, false),
                dividerLine(),
                buildStatusOption("Invisible", DiscordTheme.gray300, false),
              ],
            ),
          ),
          SizedBox(height: 15.h),
          Container(
            decoration: BoxDecoration(
              color: DiscordTheme.backgroundDarker,
              borderRadius: BorderRadius.circular(10.r),
            ),
            padding: EdgeInsets.only(left: 10.w, top: 15.h, bottom: 15.h),
            child: Row(
              children: [
                Icon(
                  Amicons.flaticon_smile_rounded_fill,
                  color: DiscordTheme.white,
                  size: 20.sp,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    "Set a custom status",
                    style: TextStyle(
                      color: DiscordTheme.white,
                      fontSize: 14.sp,
                      fontFamily: AppFonts.ggsans,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget dividerLine() {
    return Column(
      children: [
        SizedBox(height: 5.h),
        Padding(
          padding: EdgeInsets.only(left: 28.sp),
          child: Divider(color: DiscordTheme.backgroundDark, thickness: 1.h),
        ),
        SizedBox(height: 5.h),
      ],
    );
  }

  Widget checkCircle(bool isCheck) {
    return Container(
      width: 20.sp,
      height: 20.sp,
      decoration: BoxDecoration(
        color: isCheck ? DiscordTheme.white : Colors.transparent,
        shape: BoxShape.circle,
        border: BoxBorder.fromBorderSide(
          BorderSide(
            color: isCheck ? DiscordTheme.brand : DiscordTheme.gray300,
            width: isCheck ? 5.sp : 2.sp,
          ),
        ),
      ),
    );
  }

  Widget buildStatusOption(String status, Color color, bool isCheck) {
    return Padding(
      padding: EdgeInsets.only(right: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  UserStatusIcon(status: status, size: 20),
                  SizedBox(width: 10.w),
                  Text(
                    status,
                    style: TextStyle(
                      color: DiscordTheme.white,
                      fontSize: 16.sp,
                      fontFamily: AppFonts.ggsans,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          checkCircle(isCheck),
        ],
      ),
    );
  }
}
