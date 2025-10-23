import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'messages_header.dart';
import 'messages_actions.dart';
import 'messages_list.dart';

class DefaultPannel extends StatelessWidget {
  const DefaultPannel({super.key});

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
