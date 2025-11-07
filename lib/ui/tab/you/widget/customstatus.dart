import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class YouCustomStatusWidget extends StatelessWidget {
  const YouCustomStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        buildCustomPosinted(Offset(100.w, -30.h), 10, 10, ""),
        buildCustomPosinted(Offset(110.w, -20.h), 20, 20, ""),
        buildCustomPosinted(
          Offset(105.w, -13.h),
          230,
          30,
          "Hit a high score",
          true,
        ),
      ],
    );
  }

  Widget buildCustomPosinted(
    Offset offset,
    int width,
    int height,
    String text, [
    bool showIcon = false,
  ]) {
    return Transform.translate(
      offset: offset,
      child: Container(
        width: !showIcon ? width.w : null,
        height: !showIcon ? height.h : null,
        constraints: showIcon
            ? BoxConstraints(
                minHeight: height.h,
                minWidth: width.w,
                maxWidth: width.w,
              )
            : null,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: DiscordTheme.backgroundDark,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: showIcon
            ? Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (showIcon)
                    Icon(
                      Amicons.vuesax_add_circle_fill,
                      size: 16.sp,
                      color: DiscordTheme.white,
                    ),
                  SizedBox(width: 6.w),

                  Flexible(
                    child: Text(
                      text,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: DiscordTheme.gray300,
                        fontFamily: AppFonts.ggsans,
                        fontStyle: FontStyle.italic,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              )
            : null,
      ),
    );
  }
}
