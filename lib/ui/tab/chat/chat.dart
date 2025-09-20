import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/models/message/message.dart';
import 'package:mob_disocrd/data/models/user/user.dart';
import 'package:mob_disocrd/data/repository/local/message.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/ui/tab/chat/widget/bottom_sheet.dart';
import 'package:mob_disocrd/ui/tab/chat/widget/chat_item.dart';
import 'package:mob_disocrd/ui/tab/chat/widget/user.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'package:mob_disocrd/ui/tab/home/widget/message_list_item.dart';

class ChatScreen extends ConsumerWidget {
  final User user;
  const ChatScreen({super.key, required this.user});

  void chatBottomSheet(BuildContext context) {
    final size = MediaQuery.of(context).size;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => FractionallySizedBox(
        heightFactor: 0.8,
        child: ChatBottomSheet(user: user, size: size),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          iconSize: 20.sp,
          icon: Icon(CupertinoIcons.arrow_left),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        leadingWidth: 20.w,
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hexToColor(user.color_code),
              ),
              padding: EdgeInsets.all(9),
              child: CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: 8.r,
                child: Image.asset(AppIcons.img_log_dark),
              ),
            ),
            SizedBox(width: 8),
            GestureDetector(
              onTap: () => chatBottomSheet(context),
              child: Row(
                children: [
                  Text(
                    user!.username ?? "",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Icon(Icons.chevron_right, size: 16.sp),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: DiscordTheme.backgroundDarker,
        surfaceTintColor: DiscordTheme.backgroundDarker,
        actions: [
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: DiscordTheme.backgroundDark,
            ),
            iconSize: 16.sp,
            icon: Icon(Icons.call),
            onPressed: () {},
          ),
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: DiscordTheme.backgroundDark,
            ),
            iconSize: 16.sp,
            icon: Icon(Icons.videocam),
            onPressed: () {},
          ),
        ],

        centerTitle: false,
      ),
      bottomSheet: BottomAppBar(
        color: DiscordTheme.backgroundDarker,

        child: Container(
          height: 50.h,
          decoration: BoxDecoration(color: DiscordTheme.backgroundDarker),
          child: Row(
            children: [
              Icon(Icons.add, color: Colors.white54, size: 20.sp),
              Icon(Icons.games, color: Colors.white54, size: 20.sp),
              Icon(Icons.card_giftcard, color: Colors.white54, size: 20.sp),

              SizedBox(width: 10.w),
              Expanded(
                child: Container(
                  height: 30.h,
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: DiscordTheme.backgroundDark,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: TextField(
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Message #${user.username}',
                              fillColor: Colors.transparent,
                              hintStyle: TextStyle(
                                color: Colors.white54,
                                fontSize: 12.sp,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(vertical: 0),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Align(
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.emoji_emotions,
                          color: Colors.white54,
                          size: 20.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Icon(Icons.mic, color: Colors.white54, size: 20.sp),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Divider(color: DiscordTheme.backgroundDark, height: 1.h),
          Expanded(
            child: Container(
              color: DiscordTheme.backgroundDarker,
              child: FutureBuilder(
                future: Services.message.getMessageByUserId(user.id),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    log('Error fetching messages: ${snapshot.error}');
                    return Center(child: Text('Error fetching messages'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(child: Text('No messages found'));
                  } else {
                    final List<MessageModel> messages = snapshot?.data ?? [];
                    return SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: messages.length + 1,
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                return Flexible(child: ChatUser(user: user));

                                return SizedBox(child: ChatUser(user: user));
                              }
                              index -= 1;
                              final message = messages[0];

                              return ChatItem(message: message, user: user);
                            },
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
          ),
          Divider(color: DiscordTheme.backgroundDark, height: 1.h),
        ],
      ),
    );
  }
}
