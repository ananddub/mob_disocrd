import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/database/database.dart';

class SidebarItem extends StatelessWidget {
  final int index;
  final ChannelData channel;
  final bool isActive;
  const SidebarItem({
    required this.index,
    required this.channel,
    required this.isActive,
    super.key,
  });
  String name() {
    if (channel.name.isNotEmpty) {
      if (channel.name.length > 2) {
        return channel.name.substring(0, 2).toUpperCase();
      } else if (channel.name.length == 2) {
        return channel.name.toUpperCase();
      } else {
        return channel.name.toUpperCase();
      }
    } else {
      return 'Channel $index';
    }
  }

  @override
  Widget build(BuildContext context) {
    print("your channel pic ${channel.pic}");
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color:
            isActive && channel.pic == null || isActive && channel.pic!.isEmpty
            ? DiscordTheme.brand
            : DiscordTheme.backgroundDark,
      ),
      height: 42.h,
      width: 40.h,
      alignment: Alignment.center,
      child: channel.pic != null && channel.pic!.isNotEmpty
          ? CircleAvatar(
              radius: 50.r,
              backgroundColor: Colors.transparent,
              backgroundImage: NetworkImage(channel.pic!),
              onBackgroundImageError: (_, __) {},
            )
          : Text(
              channel.name.isNotEmpty ? name() : '',
              style: TextStyle(color: Colors.white, fontSize: 16.sp),
            ),
    );
  }
}
