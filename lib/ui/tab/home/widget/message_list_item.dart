import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class MessageListItem extends StatelessWidget {
  final int index;
  const MessageListItem({required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Handle tap event
      },
      child: Ink(
        child: ListTile(
          style: ListTileStyle.list,
          contentPadding: EdgeInsets.only(left: 10.w),
          leading: CircleAvatar(
            radius: 16.r,
            backgroundColor: DiscordTheme.backgroundDark,
            child: Image.asset(AppIcons.logo),
          ),
          title: Text(
            'User $index',
            style: TextStyle(
              color: Colors.white,
              fontFamily: AppFonts.ggsans,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            'Last message from user $index',
            style: TextStyle(
              color: Colors.white70,
              fontFamily: AppFonts.ggsans,
              fontSize: 10.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          trailing: Text(
            '2:30 PM',
            style: TextStyle(
              color: Colors.white54,
              fontFamily: AppFonts.ggsans,
              fontSize: 10.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
