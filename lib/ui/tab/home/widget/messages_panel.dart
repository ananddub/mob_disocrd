import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/tab/home/widget/server_page.dart';
import 'package:mob_disocrd/ui/tab/home/widget/sidebar.dart';
import 'package:mob_disocrd/ui/tab/home/widget/user_page.dart';

class MessagePannel extends ConsumerStatefulWidget {
  const MessagePannel({super.key});

  @override
  ConsumerState<MessagePannel> createState() => _MessagePannelState();
}

class _MessagePannelState extends ConsumerState<MessagePannel> {
  @override
  Widget build(BuildContext context) {
    final index = ref.watch(sidebarIndex);
    return Container(
      decoration: BoxDecoration(
        color: DiscordTheme.backgroundDarker,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20.r)),
      ),
      padding: index == 0
          ? EdgeInsets.only(top: 10.h, right: 10.w)
          : EdgeInsets.zero,
      child: index == 0 ? DefaultPannel() : ServerPage(),
    );
  }
}
