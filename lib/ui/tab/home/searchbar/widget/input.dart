import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class FriendSerchInput extends StatelessWidget {
  const FriendSerchInput();

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: DiscordTheme.backgroundDark,
        prefixIcon: Icon(Icons.search, color: DiscordTheme.white, size: 20.sp),
        prefixIconConstraints: BoxConstraints(minWidth: 40.w, minHeight: 40.h),
        hintText: 'Search',
        hintStyle: TextStyle(
          color: DiscordTheme.white,
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          fontFamily: AppFonts.ggsans,
        ),
        isDense: true,
        contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100.r),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
