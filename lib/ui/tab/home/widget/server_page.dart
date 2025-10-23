import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/ui/server/edit_bottom_sheet.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'package:mob_disocrd/ui/tab/home/widget/expandable_list.dart';
import 'package:mob_disocrd/ui/tab/home/widget/sidebar.dart';
import 'messages_header.dart';

class ServerPage extends ConsumerWidget {
  const ServerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channel = ref.read(activeChannel);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2.h,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 10.h,
            left: 10.w,
            right: 10.w,
            bottom: 5.h,
          ),
          child: GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: DiscordTheme.black,
                builder: (context) => DraggableScrollableSheet(
                  expand: false,
                  snap: true,
                  snapSizes: [0.9],
                  initialChildSize: 0.9,
                  minChildSize: 0.4,
                  maxChildSize: 0.9,
                  builder: (context, scrollController) {
                    return EditServerBottomSheet(
                      channel: channel,
                      scrollController: scrollController,
                    );
                  },
                ),
              );
            },
            child: MessagesHeader(title: channel!.name),
          ),
        ),
        MessagesActions(),
        Divider(),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.w),
            child: StreamBuilder(
              stream: getGroup(ref),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return SizedBox.shrink();
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (snapshot.hasData) {
                  final channels = snapshot.data;
                  if (channels == null || channels.isEmpty) {
                    return Center(
                      child: Text(
                        'No channels found',
                        style: TextStyle(color: Colors.white70),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: channels.length,
                    itemBuilder: (context, index) {
                      final item = channels[index];
                      return ExpandableList(gruop: item!);
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class MessagesActions extends StatelessWidget {
  const MessagesActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 10.w),
        Flexible(
          child: SizedBox(
            height: 40.h,
            child: TextField(
              style: TextStyle(fontSize: 14.sp),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 0.h),
                filled: true,
                fillColor: DiscordTheme.backgroundDark,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(2000.r)),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(2000.r)),
                  borderSide: BorderSide.none,
                ),
                hintText: 'Search',
                hintStyle: TextStyle(
                  color: Colors.white70,
                  fontFamily: AppFonts.ggsans,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.white70,
                  size: 14.h,
                ),
              ),
            ),
          ),
        ),
        IconButton.filled(
          onPressed: () {},
          style: IconButton.styleFrom(
            backgroundColor: DiscordTheme.backgroundDark,
            padding: EdgeInsets.all(8.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
            shadowColor: Colors.transparent,
          ),
          icon: Icon(
            Amicons.iconly_add_user_fill,
            color: Colors.white70,
            size: 16.h,
          ),
        ),
        IconButton.filled(
          onPressed: () {},
          style: IconButton.styleFrom(
            backgroundColor: DiscordTheme.backgroundDark,
            padding: EdgeInsets.all(8.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
            shadowColor: Colors.transparent,
          ),
          icon: Icon(
            Amicons.iconly_calendar_fill,
            color: Colors.white70,
            size: 16.h,
          ),
        ),
      ],
    );
  }
}
