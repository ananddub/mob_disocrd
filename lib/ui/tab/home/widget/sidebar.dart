import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/ui/tab/home/widget/message_list_item.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:rxdart/rxdart.dart';
import 'sidebar_item.dart';

final sidebarIndex = StateProvider<int>((ref) => 0);
final activeChannel = StateProvider<ChannelData?>((ref) => null);

class Sidebar extends ConsumerWidget {
  Sidebar({super.key});
  final BehaviorSubject<List<GetMessageUnreadTotalResult?>> unreadTotal =
      BehaviorSubject.seeded([]);

  void listner() {
    Services.message.getUnReadTotal().watch().listen((event) {
      unreadTotal.add(event);
    });
  }

  Widget buildSidebarIcon({
    required IconData icon,
    required Color color,
    required bool isActive,
    Color? iconColor,
    Widget? below,
    VoidCallback? onTap,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100.r),
              color: isActive
                  ? DiscordTheme.brand
                  : DiscordTheme.backgroundDark,
            ),
            height: 42.h,
            width: 40.h,
            child: Icon(icon, color: iconColor ?? Colors.white, size: 28.sp),
          ),
        ),
        if (below != null) below,
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(sidebarIndex);

    return Container(
      width: 50.h,
      // width: 100.w,
      height: double.infinity,
      color: DiscordTheme.black,
      child: StreamBuilder<List<ChannelData?>>(
        stream: Services.channel.getAllChannels().watch(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
                style: TextStyle(color: Colors.white, fontSize: 12.sp),
              ),
            );
          }
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(color: DiscordTheme.brand),
            );
          }
          final data = snapshot.data!;
          return ReorderableListView.builder(
            itemCount: data.length + 2,
            onReorder: (oldIndex, newIndex) {
              if (oldIndex == 0 || oldIndex == data.length + 1) return;
              if (newIndex == 0 || newIndex == data.length + 2) return;

              if (newIndex > oldIndex) newIndex -= 1;
              final movedItem = data.removeAt(oldIndex - 1);
              data.insert(newIndex - 1, movedItem);
              Services.channel.updateChannelPosition(data);
            },
            proxyDecorator:
                (Widget child, int index, Animation<double> animation) {
                  return Material(
                    elevation: 6,
                    color: Colors.transparent,
                    child: AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: child,
                        );
                      },
                      child: child,
                    ),
                  );
                },
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  key: ValueKey('##default-0'),
                  padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 4.w),
                  child: buildSidebarIcon(
                    icon: Amicons.iconly_chat_fill,
                    color: DiscordTheme.brand,
                    isActive: selectedIndex == 0,
                    below: Divider(
                      color: DiscordTheme.backgroundDarker,
                      thickness: 2.h,
                      height: 10.h,
                    ),
                    onTap: () {
                      ref.read(sidebarIndex.notifier).state = 0;
                      ref.read(activeChannel.notifier).state = null;
                    },
                  ),
                );
              } else if (index == data.length + 1) {
                return Padding(
                  key: ValueKey('default-${data.length + 1}'),
                  padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 4.w),
                  child: GestureDetector(
                    onTap: () {
                      context.push(AppRoute.createServer);
                    },
                    child: Container(
                      height: 42.h,
                      width: 40.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        color: DiscordTheme.backgroundDark,
                      ),
                      child: Icon(
                        Icons.add,
                        color: DiscordTheme.green,
                        size: 28.sp,
                      ),
                    ),
                  ),
                );
              } else {
                final itemIndex = index - 1;
                final channelData = data[itemIndex];
                if (channelData == null) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  key: ValueKey('default-$itemIndex'),
                  padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 4.w),
                  child: GestureDetector(
                    onTap: () {
                      ref.read(sidebarIndex.notifier).state = itemIndex + 1;
                      ref.read(activeChannel.notifier).state = channelData;
                      debugPrint("index ${channelData.uniqueId}");
                    },
                    child: SidebarItem(
                      index: itemIndex,
                      channel: channelData,
                      isActive: (selectedIndex - 1) == itemIndex,
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  Widget avtar(GetMessageUnreadTotalResult user) {
    return AdvancedAvatar(
      statusSize: 12.sp,
      statusColor: getStatusColorCode(user.status),
      image: user.profilePic != null && user.profilePic!.isNotEmpty
          ? NetworkImage(user.profilePic!)
          : null,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: hexToColor(user.colorCode),
        ),
        padding: EdgeInsets.all(10.w),
        child: CircleAvatar(
          radius: 15.r,
          backgroundColor: Colors.transparent,
          child: Image.asset(AppIcons.img_log_dark),
        ),
      ),
      children: [
        Align(
          alignment: Alignment.bottomRight,
          child: Container(
              width: 16.0,
              height: 16.0,
              color: DiscordTheme.red,
              child: Center(
                child: Text(
                  user.total.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )),

          ),
        ),
      ],
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 16.0)],
      ),
    );
  }
}
