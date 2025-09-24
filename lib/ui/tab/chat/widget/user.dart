import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/ui/tab/home/widget/message_list_item.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:rxdart/rxdart.dart';

class ChatUser extends ConsumerWidget {
  final BehaviorSubject<UserData?> user;
  const ChatUser({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 4.w, bottom: 10.w, top: 10.w),
      child: StreamBuilder(
        stream: user.stream,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (asyncSnapshot.hasError) {
            return Center(child: Text('Error: ${asyncSnapshot.error}'));
          }
          if (asyncSnapshot.data == null) {
            return Center(child: Text('User not found'));
          }
          final user = asyncSnapshot.data!;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  avtar(user),
                  SizedBox(width: 10.w),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                user.username,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 2.h),
              Text(
                '${user.bio}',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: DiscordTheme.gray300,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget avtar(UserData user) {
    return AdvancedAvatar(
      statusSize: 12.sp,
      size: 80.r,
      statusColor: getStatusColorCode(user.status),
      image: user.profilePic != null && user.profilePic!.isNotEmpty
          ? NetworkImage(user.profilePic!)
          : null,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: hexToColor(user.colorCode),
        ),
        padding: EdgeInsets.all(20.r),
        child: CircleAvatar(
          radius: 60.r,
          backgroundColor: Colors.transparent,
          child: Image.asset(AppIcons.img_log_dark),
        ),
      ),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 16.0)],
      ),
    );
  }
}
