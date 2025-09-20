import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/data/models/message/message.dart';
import 'package:mob_disocrd/data/models/user/user.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'package:mob_disocrd/ui/tab/home/widget/message_list_item.dart';

class ChatItem extends ConsumerWidget {
  final MessageModel message;
  final User user;
  const ChatItem({Key? key, required this.message, required this.user})
    : super(key: key);
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final defaultUserAsync = ref.watch(userProvder(1));
    final defaultUser = defaultUserAsync.value;
    if (defaultUser == null) {
      // Show a placeholder or loading indicator if user is not loaded yet
      return SizedBox.shrink();
    }
    return Container(
      padding: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 10.w, top: 10.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          defaultUser.id == message.sender_id
              ? Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: hexToColor(defaultUser.color_code),
                  ),
                  padding: EdgeInsets.all(10),
                  child: CircleAvatar(
                    backgroundColor: Colors.transparent,
                    radius: 9.r,
                    child: defaultUser.profile_pic != null
                        ? Image.network(defaultUser.profile_pic!)
                        : Image.asset(AppIcons.img_log_dark),
                  ),
                )
              : Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: hexToColor(user.color_code),
                  ),
                  padding: EdgeInsets.all(10),
                  child: CircleAvatar(
                    backgroundColor: Colors.transparent,
                    radius: 9.r,
                    child: user.profile_pic != null
                        ? Image.network(user.profile_pic!)
                        : Image.asset(AppIcons.img_log_dark),
                  ),
                ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  defaultUser.id == message.sender_id
                      ? defaultUser.username
                      : user.username,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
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
}
