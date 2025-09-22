import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/models/channel/channel.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/ui/server/create_server_screen.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'sidebar_item.dart';

final sidebarIndex = StateProvider<int>((ref) => 0);
final activeChannel = StateProvider<Channel?>((ref) => null);

class Sidebar extends ConsumerStatefulWidget {
  const Sidebar({Key? key}) : super(key: key);

  @override
  ConsumerState<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends ConsumerState<Sidebar> {
  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(sidebarIndex);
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

    return Container(
      width: 50.h,
      // width: 100.w,
      height: double.infinity,
      color: DiscordTheme.black,
      child: ref
          .watch(serverProvider)
          .when(
            error: (error, stackTrace) => Center(
              child: Text(
                error.toString(),
                style: TextStyle(color: Colors.white, fontSize: 12.sp),
              ),
            ),
            loading: () => Center(
              child: CircularProgressIndicator(color: DiscordTheme.brand),
            ),

            data: (data) {
              return ReorderableListView.builder(
                itemCount: data.length + 2,
                onReorder: (oldIndex, newIndex) {
                  if (oldIndex == 0 || oldIndex == data.length + 1) return;
                  if (newIndex == 0 || newIndex == data.length + 2) return;

                  if (newIndex > oldIndex) newIndex -= 1;
                  print('new index $newIndex');
                  setState(() {
                    final channel = data[oldIndex - 1];

                    final movedItem = data.removeAt(oldIndex - 1);
                    data.insert(newIndex - 1, movedItem);
                    Services.channel.updateChannelPosition(data);
                  });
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
                      padding: EdgeInsets.symmetric(
                        vertical: 4.h,
                        horizontal: 4.w,
                      ),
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
                      padding: EdgeInsets.symmetric(
                        vertical: 4.h,
                        horizontal: 4.w,
                      ),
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
                    return Padding(
                      key: ValueKey('default-$itemIndex'),
                      padding: EdgeInsets.symmetric(
                        vertical: 4.h,
                        horizontal: 4.w,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          ref.read(sidebarIndex.notifier).state = itemIndex + 1;
                          ref.read(activeChannel.notifier).state =
                              data[itemIndex];
                          debugPrint("index ${data[index].unique_id}");
                        },
                        child: SidebarItem(
                          index: itemIndex,
                          channel: data[itemIndex],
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
}
