import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';

class MessagesHeader extends StatelessWidget {
  final String title;
  const MessagesHeader({required this.title, super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontFamily: AppFonts.ggsans,
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        Icon(Icons.keyboard_arrow_right, color: Colors.white, size: 16.sp),
      ],
    );
  }
}
