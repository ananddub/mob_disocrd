import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/models/user/user.dart';
import 'package:mob_disocrd/data/repository/local/user.dart';
import 'package:mob_disocrd/ui/tab/chat/widget/user.dart';

class ChatBottomSheet extends StatelessWidget {
  final User user;
  final Size size;
  const ChatBottomSheet({super.key, required this.user, required this.size});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: DiscordTheme.yellowLight,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                ),
                height: size.height * 0.15,
                width: size.width,
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 8.0.h),
                  child: SizedBox(
                    width: size.width * 0.1,
                    child: Divider(
                      height: 1,
                      thickness: 3,
                      radius: BorderRadius.circular(100.r),
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(0, 50.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ChatUser(user: user),
                    SizedBox(height: 10.h),
                    Padding(
                      padding: EdgeInsets.only(left: 8.0.w, right: 8.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 50.w,
                        children: [
                          Column(
                            spacing: 2.h,
                            children: [
                              IconButton.filled(
                                onPressed: () {},
                                style: IconButton.styleFrom(
                                  backgroundColor: DiscordTheme.backgroundDark,
                                  padding: EdgeInsets.all(15.r),
                                ),
                                icon: Icon(Icons.message),
                              ),
                              Text("Messages"),
                            ],
                          ),
                          Column(
                            spacing: 2.h,
                            children: [
                              IconButton.filled(
                                onPressed: () {},

                                style: IconButton.styleFrom(
                                  backgroundColor: DiscordTheme.backgroundDark,
                                  padding: EdgeInsets.all(15.r),
                                ),
                                icon: Icon(Icons.call),
                              ),
                              Text("Call"),
                            ],
                          ),
                          Column(
                            spacing: 2.h,
                            children: [
                              IconButton.filled(
                                onPressed: () {},
                                style: IconButton.styleFrom(
                                  backgroundColor: DiscordTheme.backgroundDark,
                                  padding: EdgeInsets.all(15.r),
                                ),
                                icon: Icon(Icons.video_call),
                              ),
                              Text("Video Call"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
