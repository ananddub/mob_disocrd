import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'widget/sidebar.dart';
import 'widget/messages_panel.dart';

final leftPageIndex = StateProvider<int>((ref) => 0);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: DiscordTheme.black,
      body: SafeArea(
        child: Row(
          children: [
            Sidebar(),
            Expanded(child: MessagePannel()),
          ],
        ),
      ),
    );
  }
}
