import 'package:amicons/amicons.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/category.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/input.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/pageview.dart';
import 'package:rxdart/rxdart.dart';

class FreindSearchBar extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: FriendSerchInput(),
        actions: [
          IconButton(
            icon: Icon(
              Amicons.flaticon_settings_sliders_rounded,
              size: 14.sp,
              color: Colors.white,
            ),
            onPressed: () {},
          ),
        ],
        centerTitle: true,
        backgroundColor: DiscordTheme.black,
      ),
      backgroundColor: DiscordTheme.black,
      body: Column(
        children: [
          FriendSearchCategoryWidget(),
          Expanded(child: FriendSearchPageView()),
        ],
      ),
    );
  }
}
