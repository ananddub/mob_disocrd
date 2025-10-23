import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class NotificationScreen extends ConsumerWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications"),
        backgroundColor: DiscordTheme.backgroundDarker,
        surfaceTintColor: DiscordTheme.backgroundDarker,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(0.2.h), // height of tint
          child: Divider(),
        ),
      ),
      body: Center(
        child: Text(
          "No new notifications",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ),
    );
  }
}
