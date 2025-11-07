import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/searchbar.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/links.dart';
import 'package:mob_disocrd/ui/tab/you/friend/widget/friendrequest.dart';
import 'package:mob_disocrd/ui/tab/you/friend/widget/searchbar.dart';

class FreindsYou extends StatelessWidget {
  const FreindsYou({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Friends',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            fontFamily: AppFonts.ggsans,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        actions: [
          GestureDetector(
            onTap: () => context.push(AppRoute.addFriends),
            child: Text(
              "Add Friends  ",
              style: TextStyle(
                color: DiscordTheme.brand,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                fontFamily: AppFonts.ggsans,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: FriendsSearchBarWidget(),
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () => context.push(AppRoute.requestFreind),
              child: FriendRequestWidget(),
            ),
          ],
        ),
      ),
    );
  }
}
