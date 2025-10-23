import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/repo/service.dart';
import 'package:mob_disocrd/data/socket/chat.dart';

class MessagesActions extends StatelessWidget {
  const MessagesActions({super.key});
  void SendFreindRequest()async{
      final userId = await Services.user.getMainUser().getSingleOrNull()
      .then((value) => value?.id);

      debugPrint("sending your  id  $userId");
      // await UserSocket.sendFreindRequest( userId == 1 ? 9 : 1);
      await MsgSocket.sendMessage("hello sir", userId == 2 ? 10 : 2);
  }
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          iconSize: 20.h,
          color: Colors.white70,
          icon: Icon(Icons.search, color: Colors.white70, size: 16.h),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: ElevatedButton(
            onPressed: SendFreindRequest,
            style: ElevatedButton.styleFrom(
              backgroundColor: DiscordTheme.backgroundDark,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100.r),
              ),
              padding: EdgeInsets.symmetric(vertical: 0.h),
              shadowColor: Colors.transparent,
            ),

            child: Text(
              'Add freinds',
              style: TextStyle(
                color: Colors.white70,
                fontFamily: AppFonts.ggsans,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
