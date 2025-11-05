
import 'package:amicons/amicons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class AddFreindInput extends StatelessWidget{
  final TextEditingController controller ;
  AddFreindInput({super.key, TextEditingController? controller})
      : controller = controller ?? TextEditingController();
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: DiscordTheme.backgroundDarker,
        hintText: 'Add by Username',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0.r),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 12.0.h),

        prefixIcon: Icon(Amicons.remix_at),
          suffixIcon: Icon(Icons.keyboard_arrow_right_outlined)
      ),
      style: TextStyle(fontFamily: AppFonts.ggsans,
          fontSize: 14.sp, fontWeight: FontWeight.w600),
      controller: controller,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9#]')),
      ],
    );
  }
}