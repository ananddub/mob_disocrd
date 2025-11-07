import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/you/friend/request/widget/toggle.dart';

class FriendRequestScreen extends StatelessWidget {
  const FriendRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Friend Requests',
          style: TextStyle(
            fontFamily: AppFonts.ggsans,
            fontWeight: FontWeight.w600,
            fontSize: 20.sp,
          ),
        ),
        backgroundColor: DiscordTheme.black,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Amicons.iconly_setting_fill,
              size: 20.sp,
              color: DiscordTheme.white,
            ),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: DiscordTheme.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            FriendRequestToggleCustom(valueNotifier: ValueNotifier(0)),
          ],
        ),
      ),
    );
  }
}
