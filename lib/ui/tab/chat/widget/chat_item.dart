import 'package:avatar_stack/avatar_stack.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'package:mob_disocrd/ui/tab/home/widget/message_list_item.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:rxdart/rxdart.dart';

class ChatItem extends ConsumerWidget {
  final MessageData message;
  final BehaviorSubject<UserData?> user;
  const ChatItem({Key? key, required this.message, required this.user})
    : super(key: key);
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 10.w, top: 10.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StreamBuilder(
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
              return avtar(asyncSnapshot.data!);
            },
          ),

          SizedBox(width: 10.w),
          // Wrap the Column in an Expanded to prevent overflow
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.value?.username ?? 'Unknown',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  message.content,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget avtar(UserData user) {
    return AdvancedAvatar(
      statusSize: 12.sp,
      image: user.profilePic != null && user.profilePic!.isNotEmpty
          ? NetworkImage(user.profilePic!)
          : null,
      statusColor: getStatusColorCode(user.status),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: hexToColor(user.colorCode),
        ),
        padding: EdgeInsets.all(10.w),
        child: CircleAvatar(
          radius: 15.r,
          backgroundColor: Colors.transparent,
          child: Image.asset(AppIcons.img_log_dark),
        ),
      ),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 16.0)],
      ),
    );
  }
}
