import 'dart:async';

import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/service.dart';
import 'package:mob_disocrd/main.dart';
import 'package:mob_disocrd/ui/tab/chat/widget/bottom_sheet.dart';
import 'package:mob_disocrd/ui/tab/chat/widget/chat_item.dart';
import 'package:mob_disocrd/ui/tab/chat/widget/user.dart';
import 'package:mob_disocrd/ui/tab/home/widget/message_list_item.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:rxdart/rxdart.dart';
import 'package:uuid/uuid.dart';

class ChatScreen extends ConsumerWidget {
  final UserData user;
  final scrollcontroller = ScrollController();
  final activeUser = BehaviorSubject<UserData?>.seeded(null);
  final senderUser = BehaviorSubject<UserData?>.seeded(null);
  final chat = BehaviorSubject<List<MessageData?>>.seeded([]);
  final textInputFocus = FocusNode();
  final isKeypadfocus = BehaviorSubject<bool>.seeded(false);
  final text = TextEditingController();
  final List<StreamSubscription> _subscriptions = [];

  ChatScreen({super.key, required this.user});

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
        child: ChatBottomSheet(user: senderUser, size: size),
      ),
    );
  }

  void sendMessage() async {
    final msgText = text.text.trim();
    if (msgText.isNotEmpty) {
      await Services.message.createMessage(
        const Uuid().v4(),
        senderUser.value!.id,
        activeUser.value!.id,
        null,
        msgText,
        false,
        false,
      );
      text.clear();
    }
  }

  void listner() {
    _subscriptions.add(
      Services.user.getMainUser().watchSingleOrNull().listen((event) {
        activeUser.add(event);
      }),
    );
    _subscriptions.add(
      Services.user.getUserById(user.id).watchSingleOrNull().listen((event) {
        senderUser.add(event);
      }),
    );
    _subscriptions.add(
      Services.message
          .getMessageByUserId(user.id)
          .watch()
          .debounceTime(Duration(milliseconds: 300))
          .listen((event) {
            chat.add(event);
            db.updateMessageReadById(true, user.id);
            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   if (scrollcontroller.hasClients) {
            //     scrollcontroller.animateTo(
            //       scrollcontroller.position.maxScrollExtent,
            //       duration: Duration(milliseconds: 300),
            //       curve: Curves.easeOut,
            //     );
            //   }
            // });
          }),
    );
  }

  void _setupFocusListener() {
    textInputFocus.addListener(() {
      isKeypadfocus.add(textInputFocus.hasFocus);
      if (!textInputFocus.hasFocus) {
        textInputFocus.unfocus();
      }
    });
  }

  @override
  void dispose() {
    scrollcontroller.dispose();
    activeUser.close();
    senderUser.close();
    chat.close();
    textInputFocus.dispose();
    text.dispose();
    isKeypadfocus.close();
    for (final sub in _subscriptions) {
      sub.cancel();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    listner();
    _setupFocusListener();

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        if (textInputFocus.hasFocus) {
          textInputFocus.unfocus();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            iconSize: 20.sp,
            icon: Icon(CupertinoIcons.arrow_left),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          leadingWidth: 20.w,
          title: StreamBuilder(
            stream: senderUser.stream,
            builder: (context, asyncSnapshot) {
              if (!asyncSnapshot.hasData || asyncSnapshot.data == null) {
                return SizedBox.shrink();
              }
              final user = asyncSnapshot.data!;
              return Row(
                children: [
                  avtar(user),
                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => chatBottomSheet(context),
                    child: Row(
                      children: [
                        Text(
                          user.username ?? "",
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
              );
            },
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
            child: StreamBuilder<bool>(
              stream: isKeypadfocus.stream,
              initialData: false,
              builder: (context, snapshot) {
                final isFocused = snapshot.data ?? false;
                return Row(
                  children: [
                    IconButton.filled(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        backgroundColor: DiscordTheme.backgroundDark,
                        iconSize: 20.sp,
                        fixedSize: Size(30.w, 30.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        shadowColor: Colors.transparent,
                      ),
                      icon: Icon(Icons.add, color: Colors.white54, size: 20.sp),
                    ),
                    if (!isFocused) ...[
                      IconButton.filled(
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor: DiscordTheme.backgroundDark,
                          iconSize: 20.sp,
                          fixedSize: Size(30.w, 30.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          shadowColor: Colors.transparent,
                        ),
                        icon: Icon(
                          Amicons.flaticon_gamepad_rounded_fill,
                          color: Colors.white54,
                          size: 20.sp,
                        ),
                      ),
                      IconButton.filled(
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor: DiscordTheme.backgroundDark,
                          iconSize: 20.sp,
                          fixedSize: Size(30.w, 30.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          shadowColor: Colors.transparent,
                        ),
                        icon: Icon(
                          Amicons.vuesax_gift_fill,
                          color: Colors.white54,
                          size: 20.sp,
                        ),
                      ),
                    ],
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
                                  focusNode: textInputFocus,
                                  controller: text,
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
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 0,
                                    ),
                                  ),
                                  onChanged: (_) {
                                    // Force rebuild to update send/emoji icon
                                    (context as Element).markNeedsBuild();
                                  },
                                ),
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Align(
                              alignment: Alignment.center,
                              child: text.text.trim().isEmpty
                                  ? Icon(
                                      Icons.emoji_emotions,
                                      color: Colors.white54,
                                      size: 20.sp,
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        sendMessage();
                                      },
                                      child: Icon(
                                        Icons.send,
                                        color: Colors.white,
                                        size: 20.sp,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Icon(Icons.mic, color: Colors.white54, size: 20.sp),
                  ],
                );
              },
            ),
          ),
        ),
        body: Column(
          children: [
            Divider(color: DiscordTheme.backgroundDark, height: 1.h),
            Expanded(
              child: Container(
                color: DiscordTheme.backgroundDarker,
                child: StreamBuilder<List<MessageData?>>(
                  stream: chat.stream,
                  builder: (context, snapshot) {
                    final List<MessageData?> messages = snapshot.data ?? [];
                    return ListView.builder(
                      controller: scrollcontroller,
                      shrinkWrap: true,
                      padding: EdgeInsets.only(bottom: 70.h),
                      itemCount: messages.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return ChatUser(user: senderUser);
                        }
                        index -= 1;
                        final message = messages[index];
                        if (message == null) {
                          return SizedBox.shrink();
                        }
                        if (message.senderId == activeUser.value?.id) {
                          return ChatItem(message: message, user: activeUser);
                        } else {
                          return ChatItem(message: message, user: senderUser);
                        }
                      },
                    );
                  },
                ),
              ),
            ),
            Divider(color: DiscordTheme.backgroundDark, height: 1.h),
          ],
        ),
      ),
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
