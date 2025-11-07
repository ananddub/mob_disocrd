import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/widget/getStatus.dart';

class UserProfileImage extends StatelessWidget {
  final String? status;
  final double? size;
  final double? statusIconSize;
  final double? statusSize;
  final double? borderIconSize;
  final double? borderSize;
  final double? statusBorderSize;
  final double? width;
  final double? height;
  final Color? borderColor;
  final Color? statusBorderColor;
  final String? displayImageUrl;
  const UserProfileImage({
    super.key,
    this.status = "offline",
    this.size = 100,
    this.statusIconSize = 16,
    this.statusSize = 32,
    this.borderIconSize = 4,
    this.borderSize = 15,
    this.statusBorderSize = 2,
    this.width = 200,
    this.height = 100,
    this.borderColor,
    this.statusBorderColor,
    this.displayImageUrl =
        "https://panchakritya.com/cdn/shop/articles/5-significant-enemies-of-lord-vishnu-beyond-good-evil-135272.jpg?v=1710775073",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: AdvancedAvatar(
        size: (size ?? 100).r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor ?? DiscordTheme.backgroundDarker,
            width: (borderSize ?? 15).w,
          ),
        ),
        children: [
          AlignCircular(
            alignment: Alignment.bottomRight,
            size: Size.square((statusSize ?? 32).w),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1000.r),
                color: statusBorderColor ?? DiscordTheme.black,
                border: Border.all(
                  color: statusBorderColor ?? DiscordTheme.black,
                  width: (statusBorderSize ?? 2).w,
                ),
              ),
              child: UserStatusIcon(
                status: status ?? "offline",
                size: (statusIconSize ?? 16).toInt(),
              ),
            ),
          ),
        ],
        child: ClipRRect(
          borderRadius: BorderRadius.circular(1000.r),
          child: SizedBox(
            width: (width ?? 200).w,
            height: (height ?? 100).h,
            child: Image.network(displayImageUrl ?? "", fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
