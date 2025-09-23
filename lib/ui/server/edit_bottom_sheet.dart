import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';

class EditServerBottomSheet extends ConsumerWidget {
  final ChannelData channel;
  final ScrollController scrollController;
  const EditServerBottomSheet({
    super.key,
    required this.channel,
    required this.scrollController,
  });

  Widget _iconCol(
    IconData icon,
    String label, {
    Color? color,
    VoidCallback? onTap,
  }) => Column(
    children: [
      IconButton.filled(
        onPressed: onTap ?? () {},
        icon: Icon(icon, color: color ?? Colors.white, size: 20.sp),
        style: IconButton.styleFrom(
          backgroundColor: DiscordTheme.backgroundDarker,
          shape: const CircleBorder(),
          padding: EdgeInsets.all(12.r),
        ),
      ),
      Text(
        label,
        style: TextStyle(color: Colors.white, fontSize: 10.sp),
      ),
    ],
  );

  Widget _listTile(
    String title, {
    VoidCallback? onTap,
    Color? color,
    FontWeight? weight,
    double? fontSize,
    Widget? subtitle,
    bool dense = false,
  }) => ListTile(
    dense: dense,
    contentPadding: EdgeInsets.zero,
    title: Text(
      title,
      style: TextStyle(
        color: color ?? Colors.white,
        fontWeight: weight ?? FontWeight.bold,
        fontSize: fontSize ?? 12.sp,
      ),
    ),
    subtitle: subtitle,
    onTap: onTap ?? () {},
  );

  Widget _switchTile(
    String title,
    bool value, {
    ValueChanged<bool>? onChanged,
    String? subtitle,
  }) => SwitchListTile(
    dense: true,
    contentPadding: EdgeInsets.zero,
    value: value,
    onChanged: onChanged ?? (v) {},
    title: Text(
      title,
      style: TextStyle(color: Colors.white, fontSize: 12.sp),
    ),
    subtitle: subtitle != null
        ? Text(
            subtitle,
            style: TextStyle(color: Colors.white54, fontSize: 10.sp),
          )
        : null,
  );

  Widget _section(
    List<Widget> children, {
    EdgeInsets? padding,
    double? radius,
  }) => Container(
    decoration: BoxDecoration(
      color: DiscordTheme.backgroundDarker,
      borderRadius: BorderRadius.circular(radius ?? 10.r),
    ),
    child: Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      child: Column(children: children),
    ),
  );

  Widget _divider() => Divider(color: Colors.white10, height: 1.h);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final indent = 150.w;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
      child: SingleChildScrollView(
        controller: scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(
              thickness: 2,
              color: Colors.white70,
              indent: indent,
              endIndent: indent,
              radius: BorderRadius.all(Radius.circular(10.r)),
            ),
            SidebarItem(index: -1, channel: channel, isActive: true),
            SizedBox(height: 5.h),
            SizedBox(height: 5.h),
            Text(
              '${channel.name} Server',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _iconCol(
                  Amicons.vuesax_polygon_matic_fill,
                  'Boost',
                  color: Colors.pinkAccent,
                ),
                _iconCol(Amicons.iconly_add_user_fill, 'Invite'),
                _iconCol(Amicons.iconly_notification_fill, 'Notification'),
                _iconCol(Amicons.remix_settings5_fill, 'Settings'),
              ],
            ),
            SizedBox(height: 20.h),
            _section([
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
                title: Text(
                  'Mark as Read',
                  style: TextStyle(
                    color: Colors.white60,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
                onTap: () {},
              ),
            ], padding: EdgeInsets.zero),
            SizedBox(height: 20.h),
            _section([
              _listTile('Create Channel'),
              _divider(),
              _listTile('Create Category'),
              _divider(),
              _listTile('Create Event'),
            ], padding: EdgeInsets.symmetric(horizontal: 10.w)),
            SizedBox(height: 20.h),
            _section([
              _listTile('Edit Per-server Profile', weight: FontWeight.w600),
              _divider(),
              _switchTile('Hide Muted Channels', false),
              _divider(),
              _switchTile(
                'Allow Direct Messages',
                true,
                subtitle: 'Anyone in the server can message you',
              ),
              _divider(),
              _switchTile(
                'Allow Message Requests',
                true,
                subtitle: 'Filter messages from members you may not know',
              ),
              _divider(),
              _listTile('Report Raid', dense: true),
              _divider(),
              _listTile('Report Server', dense: true),
              _divider(),
              _listTile(
                'Security Actions',
                color: Colors.redAccent,
                weight: FontWeight.bold,
                dense: true,
              ),
            ]),
            SizedBox(height: 20.h),
            Text(
              'Devloper Mode',
              style: TextStyle(color: Colors.white70, fontSize: 12.sp),
            ),
            SizedBox(height: 5.h),
            _section([_listTile('Copy Server ID', weight: FontWeight.bold)]),
            SizedBox(height: 50.h),
          ],
        ),
      ),
    );
  }
}

class SidebarItem extends StatelessWidget {
  final int index;
  final ChannelData channel;
  final bool isActive;
  const SidebarItem({
    required this.index,
    required this.channel,
    required this.isActive,
    super.key,
  });
  String name() {
    if (channel.name.isNotEmpty) {
      if (channel.name.length > 2) {
        return channel.name.substring(0, 2).toUpperCase();
      } else if (channel.name.length == 2) {
        return channel.name.toUpperCase();
      } else {
        return channel.name.toUpperCase();
      }
    } else {
      return 'Channel $index';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color:
            isActive && channel.pic == null ||
                isActive && channel.pic != null && channel.pic!.isEmpty
            ? DiscordTheme.brand
            : DiscordTheme.backgroundDark,
      ),
      height: 60.h,
      width: 60.h,
      alignment: Alignment.center,
      child: channel.pic != null && channel.pic!.isNotEmpty
          ? CircleAvatar(
              radius: 50.r,
              backgroundImage: NetworkImage(channel.pic!),
              backgroundColor: Colors.transparent,
            )
          : Text(
              channel.name.isNotEmpty ? '${name()}s' : '',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
    );
  }
}
