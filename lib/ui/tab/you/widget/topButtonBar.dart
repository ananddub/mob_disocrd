import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class YouTopButtonBar extends StatelessWidget {
  YouTopButtonBar({super.key});
  Widget customButton({
    required IconData icon,
    String? text = null,
    required Function() onPress,
  }) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          child: Row(
            spacing: 10.w,
            children: [
              Icon(icon, color: Colors.white, size: 16.sp),
              if (text != null)
                Text(
                  text!,
                  style: TextStyle(color: Colors.white, fontSize: 14.sp),
                ),
            ],
          ),
        ),
        decoration: BoxDecoration(
          color: DiscordTheme.backgroundDark.withOpacity(0.8),
          borderRadius: BorderRadius.circular(1000.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: kToolbarHeight - 25.h),
        Padding(
          padding: EdgeInsets.only(right: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              customButton(icon: Amicons.vuesax_shop_fill, onPress: () {}),
              SizedBox(width: 10.w),
              customButton(
                icon: Amicons.remix_fire_fill,
                text: "Nitro",
                onPress: () {},
              ),
              SizedBox(width: 10.w),
              customButton(icon: Amicons.iconly_setting_fill, onPress: () {}),
            ],
          ),
        ),
      ],
    );
  }

  final style = IconButton.styleFrom(
    backgroundColor: DiscordTheme.backgroundDark.withOpacity(0.8),
    iconSize: 16.sp,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)),
    shadowColor: Colors.transparent,
  );
}
