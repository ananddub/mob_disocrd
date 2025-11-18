import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_stickers.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/home/addfreind/widget/FreindButton.dart';

class FindFreindCard extends StatelessWidget {
  Future<void> _onFindFreinds() async {
    // Implement your find friends logic here
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DiscordTheme.backgroundDarker,
        borderRadius: BorderRadius.circular(10.r),
      ),
      height: 310.h,
      padding: EdgeInsets.all(10.h),
      child: SizedBox.expand(
        child: Column(
          children: [
            SizedBox(
              width: 225.w,
              child: Stack(children: [Image.asset(AppStickers.freind)]),
            ),
            SizedBox(height: 10.h),
            Text(
              "Find your Friends",
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16.sp,
                fontFamily: AppFonts.ggsans,
              ),
            ),
            SizedBox(height: 10.h),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Sync your phone's contacts to find people you know on Discord.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: DiscordTheme.white),
                ),
                SizedBox(height: 6.h),
                GestureDetector(
                  onTap: () {
                    // TODO: open learn more page
                  },
                  child: Text(
                    "Learn more",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: FreindButton(
                    login: _onFindFreinds,
                    isLoading: ValueNotifier(false),
                    text: "Find freinds",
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
