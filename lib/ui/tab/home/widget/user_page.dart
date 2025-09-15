import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'messages_header.dart';
import 'messages_actions.dart';
import 'messages_list.dart';

class DefaultPannel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2.h,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: MessagesHeader(title: "Messages"),
        ),
        MessagesActions(),
        Expanded(child: MessagesList()),
      ],
    );
  }
}
