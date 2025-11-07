import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class FriendsSearchBarWidget extends StatelessWidget {
  const FriendsSearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: DiscordTheme.backgroundDarker,
        hintText: 'Search',
        prefixIcon: Icon(CupertinoIcons.search),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0.r)),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16.0.w,
          vertical: 12.0.h,
        ),
      ),
    );
  }
}
