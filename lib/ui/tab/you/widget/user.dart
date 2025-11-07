import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:mob_disocrd/ui/widget/getStatus.dart';

Color getStatusColorCode(code) {
  switch (code) {
    case "online":
      return DiscordTheme.green;
    case "idle":
      return DiscordTheme.yellow;
    case "dnd":
      return DiscordTheme.red;
    case "invisible":
      return DiscordTheme.backgroundDark;
    case "offline":
      return DiscordTheme.backgroundDark;
    default:
      return DiscordTheme.backgroundDark;
  }
}

class YouUserProfilePicWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String displayImageUrl =
        "https://panchakritya.com/cdn/shop/articles/5-significant-enemies-of-lord-vishnu-beyond-good-evil-135272.jpg?v=1710775073";
    final userStatus = ref.watch(statusProvider);

    Color statusColor;

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: AdvancedAvatar(
        size: 100.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: DiscordTheme.backgroundDarker, width: 4.w),
        ),
        statusSize: 15.sp,
        children: [
          AlignCircular(
            alignment: Alignment.bottomRight,
            size: Size.square(32.w),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1000.r),
                color: DiscordTheme.black,
                border: Border.all(color: DiscordTheme.black, width: 2.w),
              ),
              child: UserStatusIcon(status: "idle", size: 16),
            ),
          ),
        ],
        child: ClipRRect(
          borderRadius: BorderRadius.circular(1000.r),
          child: SizedBox(
            width: 200.w,
            height: 100.h,
            child: Image.network(displayImageUrl, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
