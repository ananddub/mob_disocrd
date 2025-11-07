import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class UserStatusIcon extends StatelessWidget {
  final int size;
  String status;
  UserStatusIcon({super.key, this.size = 16, required this.status});
  @override
  Widget build(BuildContext context) {
    status = status.toLowerCase();
    if (status == "online") {
      return Icon(
        CupertinoIcons.circle_fill,
        color: DiscordTheme.green,
        size: size.w,
      );
    } else if (status == "idle") {
      return Transform.rotate(
        angle: 180.7,
        child: Icon(
          Amicons.remix_moon_fill,
          color: DiscordTheme.yellow,
          size: size.w,
        ),
      );
    } else if (status == "dnd" || status == "do not disturb") {
      return Icon(
        Amicons.vuesax_minus_cirlce_fill,
        color: DiscordTheme.red,
        size: size.w,
      );
    }
    return Icon(
      Amicons.vuesax_record_circle_fill,
      color: DiscordTheme.gray300,
      size: size.w,
    );
  }
}
