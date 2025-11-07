import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';
class OptionItem {
  final IconData icon;
  final String label;
  final bool isFill;
  final Color bg;
  final Color iconColor;
  final VoidCallback onPressed;

  OptionItem({required this.icon,
    required this.label,
    required this.onPressed,
    this.isFill = false,
    this.bg = DiscordTheme.backgroundDark,
    this.iconColor = DiscordTheme.white});
}
class OptionBar extends StatelessWidget {
  OptionBar({super.key});
  //share invite,copy link,oq code,messages,email,telegram,whatsapp
  final List<OptionItem> data = [
    OptionItem(
      icon: Amicons.lucide_share,
      label: 'Add Friend',
      bg: Color.fromRGBO(44, 45, 53, 1.0),
      iconColor: Color.fromRGBO(219, 220, 223, 1.0),
      onPressed: () {},
    ),
    OptionItem(
      icon: Amicons.flaticon_link_sharp,
      label: 'Copy Link',
      onPressed: () {},
    ),
    OptionItem(
      icon: Amicons.vuesax_scan_barcode_fill,
      label: 'QR Code',
      onPressed: () {},
    ),
    OptionItem(
      icon: Amicons.remix_chat1_fill,
      label: 'Message',
      isFill: true,
      onPressed: () {},
    ),
    OptionItem(
      icon: Amicons.iconly_message_fill,
      label: 'Email',
      onPressed: () {},
    ),
    OptionItem(
      icon: Icons.telegram_outlined,
      label: 'Telegram',
      bg: Colors.blue,
      onPressed: () {},
    ),
    OptionItem(
      icon: Icons.call,
      label: 'WhatsApp',
      bg: Colors.green,
      onPressed: () {},
    ),
  ];
  Widget buildOptionItem(OptionItem item) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: item.onPressed,
          icon: Icon(item.icon , size: 20.h),
          style: IconButton.styleFrom(
            backgroundColor: item.bg,
            foregroundColor: item.iconColor,
            padding: EdgeInsets.all(10.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
            shadowColor: Colors.transparent,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          item.label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
            fontFamily: AppFonts.ggsans
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: ListView.separated(
          itemCount: data.length,
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          separatorBuilder: (context, index) => SizedBox(width: 10.w),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return buildOptionItem(data[index]);
          }),
    );
  }
}
