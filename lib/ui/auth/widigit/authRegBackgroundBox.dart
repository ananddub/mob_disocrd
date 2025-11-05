import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

// AuthBackgroundBox
class AuthRegBackgroundBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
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
            offset: Offset(140.w, 60.h),
            child: CircleAvatar(
              radius: 40.r,
              backgroundColor: DiscordTheme.backgroundDark,
            ),
          ),
        ),

        Expanded(
          child: Transform.translate(
            offset: Offset(300.w, 60.h + 150.h),
            child: CircleAvatar(
              radius: 40.r,
              backgroundColor: DiscordTheme.backgroundDark,
            ),
          ),
        ),
      ],
    );
  }
}
