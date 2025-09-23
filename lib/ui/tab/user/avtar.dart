import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

enum UserStatus { online, idle, doNotDisturb, invisible, offline }

final statusProvider = StateProvider<UserStatus>((ref) => UserStatus.online);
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

class UserImage extends ConsumerWidget {
  final String? imageUrl;
  const UserImage({Key? key, this.imageUrl}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String displayImageUrl =
        imageUrl ??
        "https://panchakritya.com/cdn/shop/articles/5-significant-enemies-of-lord-vishnu-beyond-good-evil-135272.jpg?v=1710775073";
    final userStatus = ref.watch(statusProvider);

    Color statusColor;
    switch (userStatus) {
      case UserStatus.online:
        statusColor = DiscordTheme.green;
        break;
      case UserStatus.idle:
        statusColor = DiscordTheme.yellow;
        break;
      case UserStatus.doNotDisturb:
        statusColor = DiscordTheme.red;
        break;
      case UserStatus.invisible:
        statusColor = DiscordTheme.backgroundDark;
        break;
      case UserStatus.offline:
        statusColor = DiscordTheme.backgroundDark;
        break;
    }

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        width: 100.w,
        height: 100.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: NetworkImage(displayImageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Transform.translate(
              offset: Offset(-6.w, -6.h),
              child: Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  color: DiscordTheme.backgroundDarker,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 14.w,
                    height: 14.h,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: DiscordTheme.backgroundDarker,
                        width: 1.w,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
