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
import 'package:mob_disocrd/data/repo/service.dart';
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
  final BehaviorSubject<List<ChannelData>> channelData = BehaviorSubject.seeded(
    [],
  );

  void listner() {
    Services.message.getUnReadTotal().watch().listen((event) {
      unreadTotal.add(event);
    });

    Services.channel.getAllChannels().watch().listen((event) {
      channelData.add(event);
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

  void moveToChat(
    BuildContext context,
    WidgetRef ref,
    GetMessageUnreadTotalResult user,
  ) {
    ref.read(sidebarIndex.notifier).state = 0;
    ref.read(activeChannel.notifier).state = null;
    context.push(
      AppRoute.chat,
      extra: UserData(
        id: user.id!,
        username: user.username!,
        email: user.email!,
        isMain: user.isMain!,
        profilePic: user.profilePic,
        colorCode: user.colorCode,
        status: user.status!,
        bio: user.bio,
        createdAt: user.createdAt!,
        updatedAt: user.updatedAt!,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    listner();
    final selectedIndex = ref.watch(sidebarIndex);
    return Container(
      width: 50.h,
      // width: 100.w,
      height: double.infinity,
      color: DiscordTheme.black,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 4.w),
              child: buildSidebarIcon(
                icon: Amicons.iconly_chat_fill,
                color: DiscordTheme.brand,
                isActive: selectedIndex == 0,

                onTap: () {
                  ref.read(sidebarIndex.notifier).state = 0;
                  ref.read(activeChannel.notifier).state = null;
                },
              ),
            ),
          ),
          StreamBuilder<List<GetMessageUnreadTotalResult?>>(
            stream: unreadTotal.stream,
            builder: (context, snapshot) {
              final users = snapshot.data ?? [];
              return SliverList(
                delegate: SliverChildBuilderDelegate(childCount: users.length, (
                  context,
                  index,
                ) {
                  final user = users[index];
                  if (user == null) return SizedBox.shrink();
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 4.h,
                      horizontal: 4.w,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        moveToChat(context, ref, user);
                      },
                      child: avtar(user),
                    ),
                  );
                }),
              );
            },
          ),
          SliverToBoxAdapter(
            child: Divider(
              color: DiscordTheme.backgroundDarker,
              thickness: 2.h,
              height: 10.h,
            ),
          ),
          StreamBuilder<List<ChannelData?>>(
            stream: channelData.stream,
            builder: (context, snapshot) {
              if (snapshot.data == null) {
                return SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final data = snapshot.data!;
              return SliverReorderableList(
                itemCount: data.length,
                onReorder: (oldIndex, newIndex) {
                  final movedItem = data.removeAt(oldIndex);
                  data.insert(newIndex, movedItem);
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
                  final itemIndex = index;
                  final channelData = data[itemIndex];
                  if (channelData == null) {
                    return Container(
                      key: ValueKey('default-$itemIndex'),
                      child: const SizedBox.shrink(),
                    );
                  }
                  return Padding(
                    key: ValueKey(channelData.id),
                    padding: EdgeInsets.symmetric(
                      vertical: 4.h,
                      horizontal: 4.w,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        ref.read(sidebarIndex.notifier).state = index + 1;
                        ref.read(activeChannel.notifier).state = channelData;
                      },
                      child: SidebarItem(
                        index: index,
                        channel: channelData,
                        isActive: (selectedIndex - 1) == index,
                      ),
                    ),
                  );
                },
              );
            },
          ),
          SliverToBoxAdapter(
            child: Padding(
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
            ),
          ),
        ],
      ),
    );
  }

  Widget avtar(GetMessageUnreadTotalResult user) {
    return AdvancedAvatar(
      statusSize: 0.sp,
      statusColor: getStatusColorCode(user.status),
      image: user.profilePic != null && user.profilePic!.isNotEmpty
          ? NetworkImage(user.profilePic!)
          : null,
      size: 43.r,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: hexToColor(user.colorCode),
        ),
        padding: EdgeInsets.all(9.w),
        child: CircleAvatar(
          radius: 15.w,
          backgroundColor: Colors.transparent,
          child: Image.asset(AppIcons.img_log_dark),
        ),
      ),
      children: [
        Align(
          alignment: Alignment.bottomRight,
          child: Transform.translate(
            offset: Offset(3.w, 3.h),
            child: Container(
              width: 20.w,
              height: 20.h,
              decoration: BoxDecoration(
                color: DiscordTheme.red,
                shape: BoxShape.circle,
                border: Border.all(color: DiscordTheme.black, width: 2.w),
              ),
              child: Center(
                child: Text(
                  user.total.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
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
