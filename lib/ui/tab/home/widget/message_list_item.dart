import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:intl/intl.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:rxdart/subjects.dart';

Color hexToColor(String? code) {
  if (code == null || code.isEmpty) {
    return Colors.grey; // Return a default color if the code is null or empty
  }
  return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
}

class MessageListItem extends ConsumerWidget {
  final MessageData message;
  final user = BehaviorSubject<UserData?>.seeded(null);
  MessageListItem({super.key, required this.message});
  void moveChat(BuildContext context, final user) {
    context.push(AppRoute.chat, extra: user);
  }

  void listner(int userId) {
    Tables.user.getUserById(userId).watchSingleOrNull().listen((event) {
      user.add(event);
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final userId = message.senderId == 1 ? message.reciverId : message.senderId;
    // listner(userId);
    return StreamBuilder(
      stream: user.stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final user = snapshot.data;
        if (user == null) {
          return Center(child: Text('User not found'));
        }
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
              contentPadding: EdgeInsets.only(left: 10.w, top: 0, bottom: 0),
              leading: avtar(user),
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
                DateFormat('HH:mm').format(
                  DateTime.fromMillisecondsSinceEpoch(message.createdAt * 1000),
                ),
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
    );
  }

  Widget avtar(UserData user) {
    return AdvancedAvatar(
      statusSize: 12.sp,
      statusColor: getStatusColorCode(user.status),
      image: user.profilePic != null && user.profilePic!.isNotEmpty
          ? NetworkImage(user.profilePic!)
          : null,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 16.0)],
      ),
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
    );
  }
}
