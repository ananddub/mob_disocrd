import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:amicons/amicons.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class YouTopButtonBar extends StatelessWidget {
  const YouTopButtonBar({super.key});

  Widget customButton({
    required IconData icon,
    String? text,
    required VoidCallback onPress,
  }) {
    final bool isIconOnly = text == null;

    return GestureDetector(
      onTap: onPress,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(1000.r),
        child: Container(
          height: 36.h,
          width: isIconOnly ? 36.h : null, // 👈 only icon buttons are perfect circle
          padding: isIconOnly
              ? EdgeInsets.zero
              : EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: DiscordTheme.backgroundDark.withOpacity(0.7),
            borderRadius: BorderRadius.circular(1000.r),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // 🔴 Red background stripes (same for all)
            if(text!=null && text.isNotEmpty)
                Positioned.fill(
                child: IgnorePointer(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Long background stripe
                      Positioned(
                        bottom: -80.h,
                        left: 50.w,
                        child: Transform.rotate(
                          angle: 45 * 3.14 / 180,
                          child: Container(
                            height: 260.h,
                            width: 12.w,
                            color: DiscordTheme.gray200.withOpacity(0.2),
                          ),
                        ),
                      ),
                      // Shorter stripe
                      Positioned(
                        bottom: -80.h,
                        right: 10.w,
                        child: Transform.rotate(
                          angle: 45 * 3.14 / 180,
                          child: Container(
                            height: 180.h,
                            width: 12.w,
                            color: DiscordTheme.gray200.withOpacity(0.2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Foreground content
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: Colors.white, size: 16.sp),
                    if (text != null) ...[
                      SizedBox(width: 6.w),
                      Text(
                        text!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: kToolbarHeight - 10.h),
        Padding(
          padding: EdgeInsets.only(right: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              customButton(icon: Amicons.vuesax_shop_fill, onPress: () {}),
              SizedBox(width: 10.w),
              customButton(
                icon: Amicons.remix_fire_fill,
                text: "Nitro", // 🔥 perfect one stays same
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
}
