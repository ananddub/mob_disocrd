import 'package:flutter/material.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/home/addfreind/widget/find_your_freind_card.dart';
import 'package:mob_disocrd/ui/tab/home/addfreind/widget/freindInput.dart';
import 'package:mob_disocrd/ui/tab/home/addfreind/widget/optionbar.dart';

class AddFriendScreen extends StatelessWidget {
  const AddFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Add Friends',
              style: TextStyle(color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFonts.ggsans
              )),
          centerTitle: true,
          backgroundColor: DiscordTheme.black,
          surfaceTintColor: DiscordTheme.black,
        ),
        backgroundColor: DiscordTheme.black,
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(child: OptionBar()),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  spacing: 10.h,
                  children: [
                    AddFreindInput(),
                    FindFreindCard()
                  ],
                ),
              ),
            ],
          ),
        )
    );
  }
}
