import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'package:mob_disocrd/ui/tab/home/widget/message_list_item.dart';

class ChatUser extends ConsumerStatefulWidget {
  final UserData user;
  const ChatUser({Key? key, required this.user}) : super(key: key);

  @override
  ConsumerState<ChatUser> createState() => _ChatUser();
}

class _ChatUser extends ConsumerState<ChatUser> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 4.w, bottom: 10.w, top: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: hexToColor(widget.user.colorCode),
                ),
                padding: EdgeInsets.all(20),
                child: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  radius: 30.r,
                  child: widget.user.profilePic != null
                      ? Image.network(widget.user.profilePic!)
                      : Image.asset(AppIcons.img_log_dark),
                ),
              ),
              SizedBox(width: 10.w),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            widget.user.username,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800),
          ),
          SizedBox(height: 2.h),
          Text(
            '${widget.user.bio}',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: DiscordTheme.gray300,
            ),
          ),
        ],
      ),
    );
  }
}
