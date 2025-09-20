import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/models/message/message.dart';
import 'package:mob_disocrd/data/models/user/user.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';

Color hexToColor(String? code) {
  if (code == null || code.isEmpty) {
    return Colors.grey; // Return a default color if the code is null or empty
  }
  return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
}

class MessageListItem extends ConsumerWidget {
  final MessageModel message;
  const MessageListItem({required this.message});
  void moveChat(BuildContext context, final user) {
    context.push('${AppRoute.chat}', extra: user);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user_id = message.sender_id == 1
        ? message.user_id
        : message.sender_id;

    return ref
        .watch(userProvder(user_id))
        .when(
          data: (user) {
            return InkWell(
              onTap: () {
                moveChat(context, user);
              },
              child: Ink(
                child: ListTile(
                  minVerticalPadding: 0,
                  dense: true,
                  visualDensity: VisualDensity.compact,
                  style: ListTileStyle.list,
                  contentPadding: EdgeInsets.only(
                    left: 10.w,
                    top: 0,
                    bottom: 0,
                  ),
                  leading: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: hexToColor(user!.color_code),
                    ),
                    padding: EdgeInsets.all(8.w),
                    child: CircleAvatar(
                      radius: 8.r,
                      backgroundColor: Colors.transparent,
                      child: Image.asset(AppIcons.img_log_dark),
                    ),
                  ),
                  title: Text(
                    user.username,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: AppFonts.ggsans,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    message.content,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white70,
                      fontFamily: AppFonts.ggsans,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  trailing: Text(
                    message.created_at.toString().substring(11, 16),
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
          },
          loading: () {
            return Center(child: CircularProgressIndicator());
          },
          error: (error, stack) {
            return Center(child: Text('Error: $error'));
          },
        );
  }
}
